From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: enforce full commit hashes on github
Date: Fri, 02 Sep 2022 09:40:29 +0000
Message-ID: <189241.rc961494609@nixpkgs.nixlore.dev>
In-Reply-To: <189241.rc960864932@nixpkgs.nixlore.dev>
References: <189241@nixpkgs.nixlore.dev> <189241.rc960864932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189241#discussion_r961494609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -453,6 +453,8 @@ In the file `pkgs/top-level/all-packages.nix` you can find fetch helpers, these
>    }
>    ```
>  
> +When fetching from GitHub commits must always be referenced by their full commit hash. This is because GitHub shares commit hashes between all forks and returns a 404 if a short commit hash is ambigious. For some 6 character commits in nixpkgs this is already the case. It is a practical DoS attack to push great amounts of auto generated commits into forks and was already [demonstrated against GitHub Actions Beta](https://blog.teddykatz.com/2019/11/12/github-actions-dos.html).

Added the grammar changes but ignored the 404 RFC link (we don't really need that here) and didn't extract the links because we don't use them in multiple places.
