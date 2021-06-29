From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skidl: unstable-2020-09-15 -> 1.0.0
Date: Tue, 29 Jun 2021 22:54:22 +0000
Message-ID: <128658.rc661015935@nixpkgs.nixlore.dev>
In-Reply-To: <128658.patch.5b85a6b1320e@nixpkgs.nixlore.dev>
References: <128658@nixpkgs.nixlore.dev> <128658.patch.5b85a6b1320e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128658#discussion_r661015935
X-GitHub-Login: SuperSandro2000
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

Not sure about this one https://github.com/xesscorp/skidl/blob/1.0.0/setup.py#L33
