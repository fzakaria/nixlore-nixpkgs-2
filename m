From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns-tools: init at 21.1
Date: Tue, 09 Mar 2021 00:48:03 +0000
Message-ID: <115459.rc589856778@nixpkgs.nixlore.dev>
In-Reply-To: <115459.patch.74a98d52d7e7@nixpkgs.nixlore.dev>
References: <115459@nixpkgs.nixlore.dev> <115459.patch.74a98d52d7e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115459#discussion_r589856778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/cjdns-tools/wrapper.sh b/pkgs/tools/admin/cjdns-tools/wrapper.sh
> @@ -0,0 +1,29 @@
> +#!/bin/bash
> +
> +export PATH="@@out@@/tools:$PATH"
> +
> +set -eo pipefail
> +
> +if ! cat /etc/cjdns.keys 2>/dev/null >/dev/null; then

```suggestion
if ! cat /etc/cjdns.keys >/dev/null 2>&1; then
```
