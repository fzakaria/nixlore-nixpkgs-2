From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aioamqp: fix dependency pamqp
Date: Sat, 08 May 2021 06:34:55 +0000
Message-ID: <122156.rc628710301@nixpkgs.nixlore.dev>
In-Reply-To: <122156.rc628705116@nixpkgs.nixlore.dev>
References: <122156@nixpkgs.nixlore.dev> <122156.rc628705116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122156#discussion_r628710301
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioamqp/default.nix b/pkgs/development/python-modules/aioamqp/default.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , buildPythonPackage
>  , fetchFromGitHub
> -, pamqp
> +, pamqp_2

Oh, I wasn't aware of that. Thanks.
I now included the patch instead
