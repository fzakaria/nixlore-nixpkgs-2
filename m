From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shells/zsh: add zsh-histdb
Date: Mon, 28 Nov 2022 02:40:03 +0000
Message-ID: <203103.rc1033074819@nixpkgs.nixlore.dev>
In-Reply-To: <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
References: <203103@nixpkgs.nixlore.dev> <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203103#discussion_r1033074819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-histdb-skim/default.nix b/pkgs/shells/zsh/zsh-histdb-skim/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "zsh-histdb-skim";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "m42e";
> +    repo = pname;
> +    rev = "f00f63f13f69c5d05daf9b9a059b55aa521a53fe";

```suggestion
    rev = "v${0.8.1}";
```
