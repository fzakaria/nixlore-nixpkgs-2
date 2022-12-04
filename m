From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcb: init at 1.2
Date: Sun, 04 Dec 2022 21:15:06 +0000
Message-ID: <203916.rc1039031090@nixpkgs.nixlore.dev>
In-Reply-To: <203916.rc1038979300@nixpkgs.nixlore.dev>
References: <203916@nixpkgs.nixlore.dev> <203916.rc1038979300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203916#discussion_r1039031090
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tcb/fix-makefiles.patch b/pkgs/tools/security/tcb/fix-makefiles.patch
> @@ -0,0 +1,54 @@
> +diff --git a/Make.defs b/Make.defs

I don't think so.
Many other projects follow GNU convention about installation directories; indeed even CMake has support to it:

https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html

https://www.gnu.org/prep/standards/html_node/Directory-Variables.html
