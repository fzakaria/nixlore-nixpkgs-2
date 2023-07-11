From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.imagededup: init at 0.3.2
Date: Tue, 11 Jul 2023 19:12:17 +0000
Message-ID: <242522.rc1260168678@nixpkgs.nixlore.dev>
In-Reply-To: <242522.rc1258981145@nixpkgs.nixlore.dev>
References: <242522@nixpkgs.nixlore.dev> <242522.rc1258981145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242522#discussion_r1260168678
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://idealo.github.io/imagededup/";
> +    description = "Finding duplicate images made easy";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ stunkymonkey ];
> +    platforms = platforms.linux;

linux was set, because i only tested it on linux.
I removed it.

It is not a cli tool. It is a library for being imported in python.
