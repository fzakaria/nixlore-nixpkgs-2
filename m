From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: enforce full commit hashes on github
Date: Sat, 03 Sep 2022 02:00:07 +0000
Message-ID: <189241.rc962086138@nixpkgs.nixlore.dev>
In-Reply-To: <189241.patch.be09c1638d11@nixpkgs.nixlore.dev>
References: <189241@nixpkgs.nixlore.dev> <189241.patch.be09c1638d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189241#discussion_r962086138
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -453,6 +453,9 @@ In the file `pkgs/top-level/all-packages.nix` you can find fetch helpers, these
>    }
>    ```
>  
> +When fetching from GitHub, commits must always be referenced by their full commit hash. This is because GitHub shares commit hashes between all forks and returns 404 if a short commit hash is ambiguous. For some 6-character commit hashes in `nixpkgs` this is already the case.

English is not my native tongue, however I suggest:
```suggestion
When fetching from GitHub, commits must always be referenced by their full commit hash. This is because GitHub shares commit hashes among all forks and returns 404 when a short commit hash is ambiguous. It already happens for some short, 6-character commit hashes in `nixpkgs`.
```
