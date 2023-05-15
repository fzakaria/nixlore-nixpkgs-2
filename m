From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opcua-widgets: init, opcua-client-gui: init
Date: Mon, 15 May 2023 13:22:15 +0000
Message-ID: <227460.rc1193830395@nixpkgs.nixlore.dev>
In-Reply-To: <227460.patch.ca4e408aadd2@nixpkgs.nixlore.dev>
References: <227460@nixpkgs.nixlore.dev> <227460.patch.ca4e408aadd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227460#discussion_r1193830395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opcua-widgets/default.nix b/pkgs/development/python-modules/opcua-widgets/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, pythonOlder
> +, fetchFromGitHub
> +, python3Packages
> +}:
> +
> +buildPythonPackage rec {
> +  version = "0.6.1";
> +  pname = "opcua-widgets";

```suggestion
  pname = "opcua-widgets";
  version = "0.6.1";
```
