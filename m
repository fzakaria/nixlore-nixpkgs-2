From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scipy: disable failing tests on aarch64-darwin
Date: Thu, 07 Sep 2023 12:27:07 +0000
Message-ID: <253531.rc1318530354@nixpkgs.nixlore.dev>
In-Reply-To: <253531.rc1318526645@nixpkgs.nixlore.dev>
References: <253531@nixpkgs.nixlore.dev> <253531.rc1318526645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253531#discussion_r1318530354
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -16,6 +16,7 @@
>  , nose
>  , pytest

Done. I moved pytestCheckHook up to replace pytest in the arguments set.
