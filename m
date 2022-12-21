From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Wed, 21 Dec 2022 04:00:16 +0000
Message-ID: <206951.rc1053961167@nixpkgs.nixlore.dev>
In-Reply-To: <206951.rc1053867736@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev> <206951.rc1053867736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#discussion_r1053961167
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -0,0 +1,134 @@
> [...]
> +  # https://github.com/utmapp/UTM/issues/2353
> +  #
> +  # This works around that by using a public DNS server other than the DNS
> +  # server that QEMU provides (normally 10.0.2.3)
> +  networking.nameservers = [ "8.8.8.8" ];
> +
> +  nix.settings = {
> +    auto-optimise-store = true;

I actually am not too attached to this setting.  I don't remember why I added it
