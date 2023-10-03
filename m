From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: fix build without cloud support
Date: Tue, 03 Oct 2023 17:13:13 +0000
Message-ID: <258801.rc1344457465@nixpkgs.nixlore.dev>
In-Reply-To: <258801.patch.4b3012c59fcf@nixpkgs.nixlore.dev>
References: <258801@nixpkgs.nixlore.dev> <258801.patch.4b3012c59fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258801#discussion_r1344457465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -336,6 +336,8 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  - Suricata was upgraded from 6.0 to 7.0 and no longer considers HTTP/2 support as experimental, see [upstream release notes](https://forum.suricata.io/t/suricata-7-0-0-released/3715) for more details.
>  
> +- Cloud support is disabled by default in `netdata` package. To enable Cloud support need use `netdataCloud` package.

```suggestion
- Cloud support in the `netdata` package is now disabled by default. To enable it use the `netdataCloud` package.
```
