From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Fri, 19 Nov 2021 23:59:05 +0000
Message-ID: <146601.rc753598220@nixpkgs.nixlore.dev>
In-Reply-To: <146601.r811763436@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev> <146601.r811763436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#discussion_r753598220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh b/pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh
> @@ -1,3 +1,4 @@
> +# shellcheck shell=bash

```suggestion
# shellcheck shell=sh
```
