From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: fix config validation with hostnames in proxy_pass
Date: Sun, 25 Dec 2022 20:13:06 +0000
Message-ID: <207413.rc1056993846@nixpkgs.nixlore.dev>
In-Reply-To: <207413.patch.ce4ebbb775d2@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev> <207413.patch.ce4ebbb775d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413#discussion_r1056993846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dns-messages/default.nix b/pkgs/development/python-modules/dns-messages/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-00gjYwEUeizid/kXxGV2WjBzO/PCpDjV2hMmYUdjPd4=";
> +  };
> +
> +  doCheck = false;

```suggestion
  # has no tests
  doCheck = false;
```
