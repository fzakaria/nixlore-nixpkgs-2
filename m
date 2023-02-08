From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 15:43:16 +0000
Message-ID: <215324.rc1100328238@nixpkgs.nixlore.dev>
In-Reply-To: <215324.rc1100322464@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.rc1100322464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100328238
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/breakpoint.section.md b/doc/hooks/breakpoint.section.md
> @@ -10,9 +10,7 @@ nativeBuildInputs = [ breakpointHook ];
>  When a build failure happens there will be an instruction printed that shows how to attach with `cntr` to the build sandbox.
>  
>  ::: {.note}
> -::: {.title}

we had the same thought but nope, that didn't show up in the docbook output. the title just ended up being a paragraph with no further adornment. :(
