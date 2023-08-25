From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: init at 0.2.7
Date: Fri, 25 Aug 2023 03:16:24 +0000
Message-ID: <251060.rc1305085717@nixpkgs.nixlore.dev>
In-Reply-To: <251060.patch.acb6c24c303c@nixpkgs.nixlore.dev>
References: <251060@nixpkgs.nixlore.dev> <251060.patch.acb6c24c303c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251060#discussion_r1305085717
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildGo118Module, fetchFromGitHub }:
> +buildGo118Module rec {
> +  version = "0.2.7";
> +  pname = "ssl-proxy";

```suggestion
  pname = "ssl-proxy";
  version = "0.2.7";
```
