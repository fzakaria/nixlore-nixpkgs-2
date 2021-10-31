From: "jwoudenberg" <jwoudenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/resilio: support secret files
Date: Sun, 31 Oct 2021 18:48:01 +0000
Message-ID: <125803.rc739861370@nixpkgs.nixlore.dev>
In-Reply-To: <125803.rc739736146@nixpkgs.nixlore.dev>
References: <125803@nixpkgs.nixlore.dev> <125803.rc739736146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125803#discussion_r739861370
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -160,14 +160,17 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
>      users.users.foo = {
>        isSystemUser = true;
>      };
>    }
>    ```
> +
>    also create a group for your user:
> +

Oops, good catch! Fixing it now.
