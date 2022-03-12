From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Sat, 12 Mar 2022 15:56:24 +0000
Message-ID: <160115.rc825317817@nixpkgs.nixlore.dev>
In-Reply-To: <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev> <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#discussion_r825317817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update.py b/pkgs/applications/editors/jetbrains/update.py
> @@ -0,0 +1,97 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i python3 -p python310 python310.pkgs.packaging python310.pkgs.requests python310.pkgs.xmltodict

```suggestion
#! nix-shell -i python3 -p python3 python3.pkgs.packaging python3pkgs.requests python3.pkgs.xmltodict
```
