From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Tue, 07 Feb 2023 01:28:00 +0000
Message-ID: <214943.rc1098083432@nixpkgs.nixlore.dev>
In-Reply-To: <214943.rc1097417764@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.rc1097417764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1098083432
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/functions/brokenMkspecsFilesDisable.sh b/pkgs/development/libraries/qt-6/functions/brokenMkspecsFilesDisable.sh
> @@ -0,0 +1,53 @@
> +# https://github.com/NixOS/nixpkgs/issues/214765
> +
> +# the functions qtPrepareTool and qtPrepareLibExecTool are defined in
> +# qtbase-dev/mkspecs/features/qt_functions.prf
> +
> +brokenMkspecsFilesDisable() {

the nixpkgs naming convention seems to be `broken-mkspecs-files-disable.sh`
