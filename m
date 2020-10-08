From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] find-cursor: init at 1.6
Date: Thu, 08 Oct 2020 15:15:54 +0000
Message-ID: <100002.rc501803290@nixpkgs.nixlore.dev>
In-Reply-To: <100002.patch.7e51cfadba87@nixpkgs.nixlore.dev>
References: <100002@nixpkgs.nixlore.dev> <100002.patch.7e51cfadba87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100002#discussion_r501803290
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/find-cursor/default.nix b/pkgs/tools/X11/find-cursor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation {
> +  version = "1.6";
> +  pname = "find-cursor";
> +
> +  src = fetchFromGitHub {
> +    owner = "arp242";
> +    repo = "find-cursor";
> +    rev = "45e937a7a334373ee26b6e33341dfb79561d2767";

You should actually use version 1.6:
```suggestion
    rev = "v${version}";
```
