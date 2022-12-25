From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: fix config validation with hostnames in proxy_pass
Date: Sun, 25 Dec 2022 20:13:47 +0000
Message-ID: <207413.rc1056993904@nixpkgs.nixlore.dev>
In-Reply-To: <207413.patch.16d07f4ad6be@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev> <207413.patch.16d07f4ad6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413#discussion_r1056993904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cli-formatter/default.nix b/pkgs/development/python-modules/cli-formatter/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  pname = "cli-formatter";
> +  version = "1.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Vpi2R0DHL9ouxsEtcyJx+reMjItlvtihfbMxJbECfak=";
> +  };
> +

```suggestion

  # has no tests
  doCheck = false;

  pythonImportsCheck = [ "cli_formatter" ];

```
