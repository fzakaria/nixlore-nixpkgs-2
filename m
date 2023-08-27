From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sun, 27 Aug 2023 20:48:23 +0000
Message-ID: <251465.rc1306720736@nixpkgs.nixlore.dev>
In-Reply-To: <251465.r1597187917@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.r1597187917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1306720736
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg-tool/default.nix b/pkgs/development/tools/vcpkg-tool/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  patches = [ change-lock-location.patch ];
> +
> +  cmakeFlags = [
> +    "-DVCPKG_DEPENDENCY_EXTERNAL_FMT=ON"
> +    "-DVCPKG_DEPENDENCY_CMAKERC=ON"
> +  ];
> +
> +  postFixup = let

Fix the indentation.

(Sorry, it is harder to write code ~~outside Emacs~~ in the GitHub web interface.)
