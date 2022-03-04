From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-bin: add support for python 3.10 and cudnn >=8.2
Date: Fri, 04 Mar 2022 10:50:27 +0000
Message-ID: <162703.rc819466726@nixpkgs.nixlore.dev>
In-Reply-To: <162703.patch.2ddeac059b7d@nixpkgs.nixlore.dev>
References: <162703@nixpkgs.nixlore.dev> <162703.patch.2ddeac059b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162703#discussion_r819466726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/prefetch.sh b/pkgs/development/python-modules/jaxlib/prefetch.sh
> @@ -0,0 +1,7 @@
> +version="$1"

```suggestion
#!/usr/bin/env bash
version="$1"
```
