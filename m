From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] generic-updater: more flexible with name, pname, version and attr path, and cleanups
Date: Wed, 28 Sep 2022 02:36:52 +0000
Message-ID: <193248.rc981886206@nixpkgs.nixlore.dev>
In-Reply-To: <193248.rc981784640@nixpkgs.nixlore.dev>
References: <193248@nixpkgs.nixlore.dev> <193248.rc981784640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193248#discussion_r981886206
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/update.nix b/pkgs/applications/video/epgstation/update.nix
> @@ -14,8 +14,8 @@ let
>      attrPath = lib.toLower pname;
>      rev-prefix = "v";
>    };
> -  updateScript = builtins.elemAt updater 0;

I am not the maintainer of the update-mirakurun and update-epgstation scripts. Therefore I will change only the minimum necessary now.
