From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add PAT support
Date: Sun, 17 Jul 2022 16:02:23 +0000
Message-ID: <181823.rc922854208@nixpkgs.nixlore.dev>
In-Reply-To: <181823.patch.68a101f5d266@nixpkgs.nixlore.dev>
References: <181823@nixpkgs.nixlore.dev> <181823.patch.68a101f5d266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181823#discussion_r922854208
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/query_registration_token.py b/nixos/modules/services/continuous-integration/github-runner/query_registration_token.py
> @@ -0,0 +1,85 @@
> +import sys, json

```suggestion
import json
```

`sys` import is unused.
