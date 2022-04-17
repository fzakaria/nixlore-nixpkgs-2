From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.casbin: 1.15.4 -> 1.15.5
Date: Sun, 17 Apr 2022 20:07:02 +0000
Message-ID: <169091.rc851798697@nixpkgs.nixlore.dev>
In-Reply-To: <169091.rc851798380@nixpkgs.nixlore.dev>
References: <169091@nixpkgs.nixlore.dev> <169091.rc851798380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169091#discussion_r851798697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casbin/default.nix b/pkgs/development/python-modules/casbin/default.nix
> @@ -9,16 +9,16 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = "pycasbin";
> -    rev = "v${version}";
> -    sha256 = "0vczml14dvvrj401r08d6b0rfn5p5kfm1wr0vrfi8rqk2z5x1w0g";
> +    rev = "refs/tags/v${version}";

I am not sure if that was intended like this. Let me clarify that.
