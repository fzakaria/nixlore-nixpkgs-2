From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.distlib: remove unnecessary and unreproducible exe's
Date: Tue, 04 Apr 2023 15:56:48 +0000
Message-ID: <224670.rc1157462889@nixpkgs.nixlore.dev>
In-Reply-To: <224670.patch.68ee8c7d3930@nixpkgs.nixlore.dev>
References: <224670@nixpkgs.nixlore.dev> <224670.patch.68ee8c7d3930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224670#discussion_r1157462889
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distlib/default.nix b/pkgs/development/python-modules/distlib/default.nix
> @@ -39,4 +43,3 @@ buildPythonPackage rec {
>      maintainers = with maintainers; [ lnl7 ];
>    };
>  }
> -

was this removing an extra trailing newline or the only one?
