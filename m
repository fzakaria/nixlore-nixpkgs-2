From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _5etools: init at 1.175.2
Date: Thu, 09 Feb 2023 21:10:05 +0000
Message-ID: <215304.rc1102027093@nixpkgs.nixlore.dev>
In-Reply-To: <215304.patch.83c770cf530f@nixpkgs.nixlore.dev>
References: <215304@nixpkgs.nixlore.dev> <215304.patch.83c770cf530f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215304#discussion_r1102027093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/5etools/default.nix b/pkgs/servers/web-apps/5etools/default.nix
> @@ -0,0 +1,19 @@
> +{ fetchFromGitHub, lib }:
> +
> +fetchFromGitHub rec {
> +  name = "5etools-${version}";

```suggestion
  pname = "5etools";
```
