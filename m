From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Tue, 14 Dec 2021 07:04:13 +0000
Message-ID: <150548.rc768367225@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc768158276@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc768158276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r768367225
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = with pkgs; [
> +    meson
> +    pkg-config
> +    ninja
> +
> +    # for docs
> +    (python39.withPackages (ps: with ps; [

Fixed this too.
