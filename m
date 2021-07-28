From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/system: replace name with pname&version
Date: Wed, 28 Jul 2021 12:37:23 +0000
Message-ID: <131710.rc678259633@nixpkgs.nixlore.dev>
In-Reply-To: <131710.patch.e170c652440d@nixpkgs.nixlore.dev>
References: <131710@nixpkgs.nixlore.dev> <131710.patch.e170c652440d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131710#discussion_r678259633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/undaemonize/default.nix b/pkgs/tools/system/undaemonize/default.nix
> @@ -1,7 +1,9 @@
>  { lib, stdenv, fetchFromGitHub }:
>  
>  stdenv.mkDerivation {
> -  name = "undaemonize-2017-07-11";
> +  pname = "undaemonize";
> +  version = "2017-07-11";

```suggestion
  version = "unstable-2017-07-11";
```
