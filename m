From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-graph: init at unstable-2023-01-01
Date: Wed, 28 Jun 2023 08:22:05 +0000
Message-ID: <239751.rc1244863914@nixpkgs.nixlore.dev>
In-Reply-To: <239751.patch.3fd348897f9f@nixpkgs.nixlore.dev>
References: <239751@nixpkgs.nixlore.dev> <239751.patch.3fd348897f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239751#discussion_r1244863914
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-graph/default.nix b/pkgs/applications/version-management/git-graph/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-tMM/mpt9yzZYSpnOGBuGLM0XTJiiyChfUrERMuyn3mQ=";
> +  };
> +
> +  cargoHash = "sha256-ZLF/l2HnIbmkayWXhjYr01M6lGaGiK2UYyp654ncxgo=";
> +
> +  meta = with lib; {
> +    description = "Command line tool to show clear git graphs arranged for your branching model";
> +    homepage = "https://github.com/mlang-42/git-graph";

Typo

```suggestion
    homepage = "https://github.com/mlange-42/git-graph";
```
