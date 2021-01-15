From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngadmin: init at unstable
Date: Fri, 15 Jan 2021 20:19:42 +0000
Message-ID: <109472.rc558572177@nixpkgs.nixlore.dev>
In-Reply-To: <109472.patch.910b4128f089@nixpkgs.nixlore.dev>
References: <109472@nixpkgs.nixlore.dev> <109472.patch.910b4128f089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109472#discussion_r558572177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ngadmin/default.nix b/pkgs/applications/networking/ngadmin/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchgit, autoreconfHook, readline }:
> +
> +stdenv.mkDerivation {
> +  pname = "ngadmin";
> +  version = "unstable";

```suggestion
  version = "unstable-XXXX-XX-XX";
```

Sadly I cannot visit the git to check the date of the commit
