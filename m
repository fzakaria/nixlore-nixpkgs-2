From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi: added support for aarch64-darwin and added script to help fetch latest plugins version
Date: Wed, 25 Aug 2021 03:37:38 +0000
Message-ID: <134624.rc695366785@nixpkgs.nixlore.dev>
In-Reply-To: <134624.patch.0ddd9aa43b36@nixpkgs.nixlore.dev>
References: <134624@nixpkgs.nixlore.dev> <134624.patch.0ddd9aa43b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134624#discussion_r695366785
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/get_latest_plugins.sh b/pkgs/tools/admin/pulumi/get_latest_plugins.sh
> @@ -0,0 +1,29 @@
> +plugins=(


```suggestion
#!/usr/bin/env bash

plugins=(
```
