From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Sat, 26 Feb 2022 13:36:45 +0000
Message-ID: <161140.rc815311779@nixpkgs.nixlore.dev>
In-Reply-To: <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r815311779
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridecat/fix_install.patch b/pkgs/tools/misc/pridecat/fix_install.patch
> @@ -0,0 +1,24 @@
> [...]
> + install: pridecat
> +-	cp pridecat /usr/local/bin/pridecat
> ++	mkdir -p ${out}/bin	
> ++	cp pridecat ${out}/bin/pridecat
> + 
> + uninstall:
> +-	rm -f /usr/local/bin/pridecat
> ++	rm -f ${out}/bin/pridecat

I don't think this is needed as it'll never be used.
