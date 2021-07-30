From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.palace: init at 0.2.5
Date: Fri, 30 Jul 2021 04:17:57 +0000
Message-ID: <131973.rc679636014@nixpkgs.nixlore.dev>
In-Reply-To: <131973.rc679404572@nixpkgs.nixlore.dev>
References: <131973@nixpkgs.nixlore.dev> <131973.rc679404572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131973#discussion_r679636014
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/palace/alure2-config.diff b/pkgs/development/python-modules/palace/alure2-config.diff
> @@ -0,0 +1,11 @@
> [...]
> ++++ b/CMakeLists.txt
> +@@ -6,5 +6,5 @@ get_target_property(include_dirs Alure2::alure2 INTERFACE_INCLUDE_DIRECTORIES)
> + message("alure2_include_dirs=${include_dirs}")
> + 
> + get_target_property(link_libraries Alure2::alure2 INTERFACE_LINK_LIBRARIES)
> +-get_target_property(libalure2 Alure2::alure2 IMPORTED_LOCATION_NOCONFIG)
> ++get_target_property(libalure2 Alure2::alure2 IMPORTED_LOCATION_RELEASE)
> + message("alure2_extra_objects=${link_libraries};${libalure2}")

Thanks for the suggestion.
