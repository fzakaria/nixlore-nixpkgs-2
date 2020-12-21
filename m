From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxi-tools: init at 1.21
Date: Mon, 21 Dec 2020 02:02:32 +0000
Message-ID: <107227.rc546474299@nixpkgs.nixlore.dev>
In-Reply-To: <107227.patch.143091fae69a@nixpkgs.nixlore.dev>
References: <107227@nixpkgs.nixlore.dev> <107227.patch.143091fae69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107227#discussion_r546474299
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lxi-tools/default.nix b/pkgs/tools/networking/lxi-tools/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "lxi-tools-1.21";
> +
> +  src = fetchFromGitHub {
> +    owner = "lxi-tools";
> +    repo = "lxi-tools";
> +    rev = "v1.21";

```suggestion
    rev = "v${version}";
```
