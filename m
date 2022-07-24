From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb2: 2.1.1 -> 2.3.0
Date: Sun, 24 Jul 2022 21:21:43 +0000
Message-ID: <180687.rc928313888@nixpkgs.nixlore.dev>
In-Reply-To: <180687.patch.bc50e7f75f16@nixpkgs.nixlore.dev>
References: <180687@nixpkgs.nixlore.dev> <180687.patch.bc50e7f75f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180687#discussion_r928313888
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -1,4 +1,4 @@
> -{ buildGoModule
> +{ buildGo118Module

This is no longer needed, nixpkgs now uses go1.18 by default
```suggestion
{ buildGoModule
```
