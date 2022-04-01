From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pylnk: Init at 0.4.2
Date: Fri, 01 Apr 2022 21:39:51 +0000
Message-ID: <166864.rc840934985@nixpkgs.nixlore.dev>
In-Reply-To: <166864.rc840910888@nixpkgs.nixlore.dev>
References: <166864@nixpkgs.nixlore.dev> <166864.rc840910888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166864#discussion_r840934985
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -186,6 +186,8 @@ in {
>  
>    actdiag = callPackage ../development/python-modules/actdiag { };
>  
> +  adafruit-io = callPackage ../development/python-modules/adafruit-io { };

It is not related whatsoever. I was getting a merge conflict error, and added that fixed it...
