From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: use postgres 13 for 21.11
Date: Thu, 22 Jul 2021 21:17:52 +0000
Message-ID: <131018.rc675168928@nixpkgs.nixlore.dev>
In-Reply-To: <131018.patch.8f79df1a2b8f@nixpkgs.nixlore.dev>
References: <131018@nixpkgs.nixlore.dev> <131018.patch.8f79df1a2b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131018#discussion_r675168928
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -11,6 +11,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `python3` now defaults to Python 3.9, updated from Python 3.8.
>  
> +- Postgresql for NixOS service now defaults to v13.

```suggestion
- PostgreSQL now defaults to major version 13.
```
