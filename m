From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jmp: init at unstable-2021-10-03
Date: Sat, 01 Jan 2022 10:58:10 +0000
Message-ID: <152972.rc777101075@nixpkgs.nixlore.dev>
In-Reply-To: <152972.patch.1bd5991c2b24@nixpkgs.nixlore.dev>
References: <152972@nixpkgs.nixlore.dev> <152972.patch.1bd5991c2b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152972#discussion_r777101075
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "jmp";
> +  # As of 2022-01-01, the latest stable version (0.0.2) fails tests with recent JAX versions,
> +  # IIUC it's fixed in https://github.com/deepmind/jmp/commit/4969392f618d7733b265677143d8c81e44085867
> +  version = "unstable-2021-10-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "deepmind";
> +    repo = "jmp";

```suggestion
    repo = pname;
```
nit
