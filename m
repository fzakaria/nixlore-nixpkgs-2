From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroshare: init at 6.6.0
Date: Thu, 10 Jun 2021 21:09:40 +0000
Message-ID: <124177.rc649534321@nixpkgs.nixlore.dev>
In-Reply-To: <124177.patch.f31f03925c1a@nixpkgs.nixlore.dev>
References: <124177@nixpkgs.nixlore.dev> <124177.patch.f31f03925c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124177#discussion_r649534321
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  postInstall = ''
> +    # BT DHT bootstrap
> +    cp libbitdht/src/bitdht/bdboot.txt $out/share/retroshare
> +  '';
> +
> +  meta = with lib; {
> +    description = "Decentralized peer to peer chat application.";
> +    homepage = "http://retroshare.sourceforge.net/";

Shouldn't this be https://retroshare.cc/index.html?
