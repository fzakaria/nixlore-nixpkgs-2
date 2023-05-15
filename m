From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opcua-widgets: init, opcua-client-gui: init
Date: Mon, 15 May 2023 13:23:41 +0000
Message-ID: <227460.rc1193832267@nixpkgs.nixlore.dev>
In-Reply-To: <227460.patch.3ab939dd0f10@nixpkgs.nixlore.dev>
References: <227460@nixpkgs.nixlore.dev> <227460.patch.3ab939dd0f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227460#discussion_r1193832267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/opcua-client-gui/default.nix b/pkgs/misc/opcua-client-gui/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, python3
> +, fetchFromGitHub
> +, python3Packages
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  version = "0.8.4";
> +  pname = "opcua-client-gui";

```suggestion
  pname = "opcua-client-gui";
  version = "0.8.4";
```
