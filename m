From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: 7.1 -> 7.2 and devicedb updated to latest
Date: Sun, 17 Jan 2021 08:30:02 +0000
Message-ID: <109566.rc559097075@nixpkgs.nixlore.dev>
In-Reply-To: <109566.patch.a239ba2c8409@nixpkgs.nixlore.dev>
References: <109566@nixpkgs.nixlore.dev> <109566.patch.a239ba2c8409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109566#discussion_r559097075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
> @@ -3,13 +3,13 @@
>  , IOKit ? null , ApplicationServices ? null }:

```suggestion
, IOKit, ApplicationServices }:
```
