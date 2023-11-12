From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 12 Nov 2023 18:38:04 +0000
Message-ID: <160346.rc1390460672@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.31e60c2fbbb6@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.31e60c2fbbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1390460672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/build-custom-component/check_manifest.py b/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
> @@ -0,0 +1,46 @@
> +#!/usr/bin/env python3
> +
> +import json
> +import importlib_metadata
> +import sys
> +
> +from packaging.requirements import Requirement

random off topic thought: I looked into modernizing pkgs/development/interpreters/python/catch_conflicts/catch_conflicts.py with importlib_metadata but the functions we are using were internal only...
