From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinned a few packages that relied on pyjwt1
Date: Tue, 18 May 2021 15:12:11 +0000
Message-ID: <123430.rc634480784@nixpkgs.nixlore.dev>
In-Reply-To: <123430.rc634289292@nixpkgs.nixlore.dev>
References: <123430@nixpkgs.nixlore.dev> <123430.rc634289292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123430#discussion_r634480784
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwoauth/default.nix b/pkgs/development/python-modules/mwoauth/default.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , buildPythonPackage
>  , six
> -, pyjwt
> +, pyjwt1

Oh, looks like **you** fixed it already @fabaff https://github.com/NixOS/nixpkgs/pull/121891 - so I reverted my change.
