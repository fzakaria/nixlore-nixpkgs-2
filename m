From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] generic-updater: more flexible with name, pname, version and attr path, and cleanups
Date: Tue, 27 Sep 2022 22:37:24 +0000
Message-ID: <193248.rc981784640@nixpkgs.nixlore.dev>
In-Reply-To: <193248.patch.5c9e6f01343f@nixpkgs.nixlore.dev>
References: <193248@nixpkgs.nixlore.dev> <193248.patch.5c9e6f01343f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193248#discussion_r981784640
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/update.nix b/pkgs/applications/video/epgstation/update.nix
> @@ -14,8 +14,8 @@ let
>      attrPath = lib.toLower pname;
>      rev-prefix = "v";
>    };
> -  updateScript = builtins.elemAt updater 0;

Might I interest you in [`_experimental-update-script-combinators.sequence`](https://github.com/NixOS/nixpkgs/blob/6910e5840f961621b440a3fcf57d503a96d5e645/pkgs/common-updater/combinators.nix#L110-L113)?
