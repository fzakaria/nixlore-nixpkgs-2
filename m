From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[staging]_stdenv:_gcc=5F11_=E2=86=92_gcc=5F12?=
Date: Mon, 16 Jan 2023 02:50:55 +0000
Message-ID: <206907.rc1070776491@nixpkgs.nixlore.dev>
In-Reply-To: <206907.rc1070737086@nixpkgs.nixlore.dev>
References: <206907@nixpkgs.nixlore.dev> <206907.rc1070737086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206907#discussion_r1070776491
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14086,7 +14086,7 @@ with pkgs;
>        num =
>          if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
>          else if (stdenv.targetPlatform.isAarch64 && stdenv.isLinux) then 9

Thanks for testing, I don't use aarch64-linux so can't help much.

If there are still rough edges then it is probably best to keep that aarch64 change as a separate ~commit~ merge request.
