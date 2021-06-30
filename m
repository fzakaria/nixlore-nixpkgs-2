From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skidl: unstable-2020-09-15 -> 1.0.0
Date: Wed, 30 Jun 2021 06:41:31 +0000
Message-ID: <128658.rc661173266@nixpkgs.nixlore.dev>
In-Reply-To: <128658.rc661015935@nixpkgs.nixlore.dev>
References: <128658@nixpkgs.nixlore.dev> <128658.rc661015935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128658#discussion_r661173266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
> @@ -1,45 +1,37 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [
> -    requests
>      future
>      kinparse
> -    enum34
>      pyspice

It's used in e.g. https://github.com/xesscorp/skidl/blob/7c7e07e4d48f8f629dd6e66c94035de86bae67fe/skidl/tools/spice.py so I left it in.
