From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Fri, 28 May 2021 00:55:40 +0000
Message-ID: <123287.rc641080434@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r641080434
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xarcan/default.nix b/pkgs/servers/x11/xarcan/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +, ninja
> +, libX11
> +}:
> +
> +let
> +  pname = "xarcan";
> +
> +  version = "master";

```suggestion
  version = "0.6.0+unstable=2021-05-27";
```
If you are using a master release, or some other form of unstable release, this is the format you need to follow:

`version = "<latest stable version>+unstable=<date of the commit you are picking, in YYYY-MM-DD format>";`

(Indeed, we are discussing and adopting this format. In a couple of days it will be submitted to an RFC. But do not worry about now, just follow it)
