From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hex: init at 0.4.2
Date: Wed, 21 Sep 2022 16:37:00 +0000
Message-ID: <190813.rc976759480@nixpkgs.nixlore.dev>
In-Reply-To: <190813.rc967882173@nixpkgs.nixlore.dev>
References: <190813@nixpkgs.nixlore.dev> <190813.rc967882173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190813#discussion_r976759480
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hex/default.nix b/pkgs/tools/misc/hex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "hex";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sitkevij";
> +    repo = "hex";
> +    rev = "v${version}";
> +    sha256 = "sha256-mxKjiciejnOTbSkCzOWdAtysRAnEv4JgntPS1qM9og8=";

I think they just mean SRI style hashes are something that we're moving towards, regardless of it being enforced for all packages by the RFC.
