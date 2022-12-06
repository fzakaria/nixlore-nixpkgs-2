From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document Import From Derivation (IFD) policy
Date: Tue, 06 Dec 2022 00:46:53 +0000
Message-ID: <204626.rc1040269369@nixpkgs.nixlore.dev>
In-Reply-To: <204626.patch.db1a83aaa4e5@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev> <204626.patch.db1a83aaa4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626#discussion_r1040269369
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -330,21 +330,25 @@ mkYarnPackage rec {
>    - The `echo 9` steps comes from this answer: <https://stackoverflow.com/a/49139496>
>    - Exporting the headers in `npm_config_nodedir` comes from this issue: <https://github.com/nodejs/node-gyp/issues/1191#issuecomment-301243919>
> 
> -## Outside of nixpkgs {#javascript-outside-nixpkgs}
> +## Outside of Nixpkgs {#javascript-outside-nixpkgs}

```suggestion
## Outside Nixpkgs {#javascript-outside-nixpkgs}
```

(picking nits, but as in not necessarily attached to the outer surface of Nixpkgs)
