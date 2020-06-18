From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 15:41:30 +0000
Message-ID: <90706.rc442322184@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc442093413@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc442093413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r442322184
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

Done (the one without /usr ). I like the GNUInstallDirs option though, I'll update my PR to digitalocean.
