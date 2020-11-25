From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check_systemd: init at 2.2.1
Date: Wed, 25 Nov 2020 20:41:29 +0000
Message-ID: <102271.rc530632678@nixpkgs.nixlore.dev>
In-Reply-To: <102271.patch.590aa37109eb@nixpkgs.nixlore.dev>
References: <102271@nixpkgs.nixlore.dev> <102271.patch.590aa37109eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102271#discussion_r530632678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/check_systemd.nix b/pkgs/servers/monitoring/nagios/plugins/check_systemd.nix
> @@ -0,0 +1,39 @@
> +{ fetchFromGitHub, python3Packages, lib }:
> +let
> +  version = "2.2.1";
> +in
> +python3Packages.buildPythonApplication rec {
> +  pname = "check_systemd";
> +  inherit version;

```suggestion

python3Packages.buildPythonApplication rec {
  pname = "check_systemd";
  version = "2.2.1";
```
