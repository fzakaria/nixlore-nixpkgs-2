From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/contributing: add lib.optional
Date: Tue, 18 May 2021 00:04:03 +0000
Message-ID: <121251.rc633941097@nixpkgs.nixlore.dev>
In-Reply-To: <121251.rc633166496@nixpkgs.nixlore.dev>
References: <121251@nixpkgs.nixlore.dev> <121251.rc633166496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121251#discussion_r633941097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -181,6 +181,21 @@
>    rev = "${version}";
>    ```
>  
> +- Filling lists condionally _should_ be done with `lib.optional(s)` instead of using `if cond then [ ... ] else null`.

Because otherwise the surrounding sentence loses context but we can add both.

```suggestion
- Filling lists condionally _should_ be done with `lib.optional(s)` instead of using `if cond then [ ... ] else null` or `if cond then [ ... ] else [ ]`.
```
