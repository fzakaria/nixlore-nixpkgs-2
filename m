From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/apeloader: init
Date: Sun, 23 Jun 2024 12:29:28 +0000
Message-ID: <187509.rc1650064828@nixpkgs.nixlore.dev>
In-Reply-To: <187509.patch.c003bc363dda@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev> <187509.patch.c003bc363dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509#discussion_r1650064828
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15003,6 +15003,10 @@ with pkgs;
>    acl2 = callPackage ../development/interpreters/acl2 { };
>    acl2-minimal = callPackage ../development/interpreters/acl2 { certifyBooks = false; };
>  
> +  apeloader = callPackage ../development/interpreters/apeloader { };

New packages should be in `pkgs/by-name`
