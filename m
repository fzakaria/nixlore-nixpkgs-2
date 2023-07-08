From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vimPlugins.chadtree: add python dependencies
Date: Sat, 08 Jul 2023 18:56:17 +0000
Message-ID: <241834.rc1257336512@nixpkgs.nixlore.dev>
In-Reply-To: <241834.patch.cdd03a70d836@nixpkgs.nixlore.dev>
References: <241834@nixpkgs.nixlore.dev> <241834.patch.cdd03a70d836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241834#discussion_r1257336512
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/std2/default.nix b/pkgs/development/python-modules/std2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "ms-jpq";
> +    repo = "std2";
> +    rev = "1080b7b657f75352481808a906939d16b6d956a1";
> +    fetchSubmodules = false;

```suggestion
```
