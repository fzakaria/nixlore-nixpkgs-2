From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkcapi: init at 1.4.0
Date: Thu, 24 Aug 2023 14:11:32 +0000
Message-ID: <246336.rc1304400863@nixpkgs.nixlore.dev>
In-Reply-To: <246336.patch.8e15df471550@nixpkgs.nixlore.dev>
References: <246336@nixpkgs.nixlore.dev> <246336.patch.8e15df471550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246336#discussion_r1304400863
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libkcapi/default.nix b/pkgs/development/libraries/libkcapi/default.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +, buildPackages
> +  # libkcapi offers more tools one can choose to disable them
> +  # for minimalization

```suggestion
  # libkcapi offers multple tools. They can be disabled for minimization.
```
