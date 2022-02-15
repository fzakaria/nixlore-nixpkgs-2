From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 15 Feb 2022 12:45:26 +0000
Message-ID: <114049.rc806792844@nixpkgs.nixlore.dev>
In-Reply-To: <114049@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r806792844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiblary3/default.nix b/pkgs/development/python-modules/fiblary3/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, sphinx
> +, testtools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fiblary3";
> +  version = "0.1.12";
> +  disabled = !isPy3k;

```suggestion
```

or use pythonOlder because python2 moved out recently.
