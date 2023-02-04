From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Sat, 04 Feb 2023 15:56:39 +0000
Message-ID: <210902.rc1096552888@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.b2fdba820a86@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.b2fdba820a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1096552888
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -209,6 +209,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [Xastir](https://xastir.org/index.php/Main_Page) can now access AX.25 interfaces via the `libax25` package.
>  
> +- `tvbrowser-bin` has been renamed to `tvbrowser`, as it is now built from source.

```suggestion
- `tvbrowser-bin` was removed, and now `tvbrowser` is built from source.
```
