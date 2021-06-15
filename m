From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/home-assistant: NixOS is an unsupported installation method
Date: Tue, 15 Jun 2021 13:37:10 +0000
Message-ID: <126895.rc651798912@nixpkgs.nixlore.dev>
In-Reply-To: <126895.patch.0ba779b869a8@nixpkgs.nixlore.dev>
References: <126895@nixpkgs.nixlore.dev> <126895.patch.0ba779b869a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126895#discussion_r651798912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -32,7 +32,7 @@
>  from rich.table import Table
>  
>  COMPONENT_PREFIX = "homeassistant.components"
> -PKG_SET = "python3Packages"
> +PKG_SET = "home-assistant.pythonPackages"

```suggestion
PKG_SET = "home-assistant.python.pkgs"
```
