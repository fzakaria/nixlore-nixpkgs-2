From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: 1.4.9 -> 1.4.10
Date: Sat, 12 Mar 2022 21:18:21 +0000
Message-ID: <163610.rc825351992@nixpkgs.nixlore.dev>
In-Reply-To: <163610.patch.3abf98e46ca5@nixpkgs.nixlore.dev>
References: <163610@nixpkgs.nixlore.dev> <163610.patch.3abf98e46ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163610#discussion_r825351992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/sngrep/default.nix b/pkgs/applications/networking/sniffers/sngrep/default.nix
> @@ -12,25 +12,15 @@
> [...]
> -    sha256 = "sha256-92wPRDFSoIOYFv3XKdsuYH8j3D8kXyg++q6VpIIMGDg=";
> +    sha256 = "sha256-P618QLk85W0oPisAGiRfpCgHCddKutUkGjwdfgsV4Es=";
>    };
>  
> -  patches = [
> -    # Pull fix pending upstream inclusion for ncurses-6.3 support:
> -    #  https://github.com/irontec/sngrep/pull/382
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
