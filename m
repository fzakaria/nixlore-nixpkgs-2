From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pylnk: Init at 0.4.2
Date: Sun, 03 Apr 2022 18:40:14 +0000
Message-ID: <166864.rc841261441@nixpkgs.nixlore.dev>
In-Reply-To: <166864.rc840910888@nixpkgs.nixlore.dev>
References: <166864@nixpkgs.nixlore.dev> <166864.rc840910888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166864#discussion_r841261441
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -186,6 +186,8 @@ in {
>  
>    actdiag = callPackage ../development/python-modules/actdiag { };
>  
> +  adafruit-io = callPackage ../development/python-modules/adafruit-io { };

`adafruit-io` was added approx. a month ago. Did you try to rebase your branch on the latest master?
