From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Mon, 22 Jun 2020 22:39:23 +0000
Message-ID: <90706.rc443863834@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc442093413@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc442093413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r443863834
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/fix-install-dir.patch b/pkgs/development/libraries/libprom/fix-install-dir.patch
> @@ -0,0 +1,10 @@
> [...]
> ++++ prometheus-client-c-0.1.1.new/prom/CMakeLists.txt	2020-06-18 01:03:43.961228664 +0000
> +@@ -137,4 +137,4 @@
> + 
> + include(CPack)
> + install(TARGETS prom ARCHIVE)
> +-install(DIRECTORY include/ DESTINATION /usr/include/)
> +\ No newline at end of file
> ++install(DIRECTORY include/ DESTINATION usr/include)

@jtojnar (sorry for the repeat message - just adding to the right conversation). That patch doesn't apply to 0.1.1.
