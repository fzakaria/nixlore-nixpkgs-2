From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Tue, 20 Jul 2021 19:34:48 +0000
Message-ID: <130824.rc673420414@nixpkgs.nixlore.dev>
In-Reply-To: <130824@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r673420414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/fix-path-to-log.patch b/pkgs/tools/cd-dvd/ventoy-bin/fix-path-to-log.patch
> @@ -0,0 +1,348 @@
> +diff -Naurp0 old/tool/WebDeepin.sh new/tool/WebDeepin.sh
> +--- tool/WebDeepin.sh	2021-07-20 17:47:30.001534634 +0300
> ++++ tool/WebDeepin.sh	2021-07-20 17:51:17.365080606 +0300
> +@@ -3 +3 @@
> +-LOGFILE=log.txt

Can we substituteInPlace log.txt instead of this patch?
