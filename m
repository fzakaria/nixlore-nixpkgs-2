From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: init at 0.3.1
Date: Sun, 24 Jan 2021 21:19:47 +0000
Message-ID: <110717.rc563351251@nixpkgs.nixlore.dev>
In-Reply-To: <110717.patch.66936d3a2cf2@nixpkgs.nixlore.dev>
References: <110717@nixpkgs.nixlore.dev> <110717.patch.66936d3a2cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110717#discussion_r563351251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +, fetchFromGitHub
> +, jinja2
> +, lib
> +, mock
> +, pexpect
> +, psutil
> +, pyserial
> +, pytest

```suggestion
, pytestCheckHook
```
