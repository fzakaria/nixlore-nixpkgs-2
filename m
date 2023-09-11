From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcdr: init at 1.1.1
Date: Mon, 11 Sep 2023 22:48:19 +0000
Message-ID: <254630.rc1322148504@nixpkgs.nixlore.dev>
In-Reply-To: <254630@nixpkgs.nixlore.dev>
References: <254630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254630#discussion_r1322148504
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastcdr/0002-Load-standard-install-dir-variables.patch b/pkgs/development/libraries/fastcdr/0002-Load-standard-install-dir-variables.patch
> @@ -0,0 +1,21 @@
> [...]
> +index ce8edad..28a6a51 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -22,6 +22,8 @@ if(PROJECT_SOURCE_DIR)
> +     set(IS_TOP_LEVEL FALSE)
> + endif()
> + 
> ++include(GNUInstallDirs)

This should be upstreamed.
