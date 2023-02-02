From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-epub: init at unstable-2022-12-25
Date: Thu, 02 Feb 2023 01:08:05 +0000
Message-ID: <213853.rc1093903893@nixpkgs.nixlore.dev>
In-Reply-To: <213853.patch.57a9c1f8e900@nixpkgs.nixlore.dev>
References: <213853@nixpkgs.nixlore.dev> <213853.patch.57a9c1f8e900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213853#discussion_r1093903893
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-epub/default.nix b/pkgs/tools/text/mdbook-epub/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +let
> +  pname = "mdbook-epub";
> +  version = "unstable-2022-12-25";
> +in rustPlatform.buildRustPackage {
> +  inherit pname version;
> +

```suggestion
in rustPlatform.buildRustPackage rec {
  pname = "mdbook-epub";
  version = "unstable-2022-12-25";

```
