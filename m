From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diylc: init at 4.15.1
Date: Wed, 09 Dec 2020 19:06:13 +0000
Message-ID: <106456.rc539570842@nixpkgs.nixlore.dev>
In-Reply-To: <106456@nixpkgs.nixlore.dev>
References: <106456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106456#discussion_r539570842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/diylc/wrapper.sh b/pkgs/applications/science/electronics/diylc/wrapper.sh
> @@ -0,0 +1,3 @@
> +#!/bin/bash

```suggestion
#!/usr/bin/env bash
```
or use the bash from nixpkgs.

Also can we inline this?
