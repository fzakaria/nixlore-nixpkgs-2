From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.auditok: init at 0.1.5
Date: Fri, 01 Sep 2023 16:39:08 +0000
Message-ID: <252715.rc1313266895@nixpkgs.nixlore.dev>
In-Reply-To: <252715.rc1312673665@nixpkgs.nixlore.dev>
References: <252715@nixpkgs.nixlore.dev> <252715.rc1312673665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252715#discussion_r1313266895
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -852,6 +852,8 @@ self: super: with self; {
>      inherit (pkgs.darwin.apple_sdk.frameworks) AudioToolbox AudioUnit CoreServices;
>    };
>  
> +  auditok_0_1_5 = callPackage ../development/python-modules/auditok_0_1_5 { };

You could still set the initial version to 0.1.5. With `passthru.skipBulkUpdate = true` the package would be excluded from mass-updates.
