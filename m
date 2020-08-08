From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhugetlbfs: init at 2.22
Date: Sat, 08 Aug 2020 08:27:47 +0000
Message-ID: <93888.rc467390980@nixpkgs.nixlore.dev>
In-Reply-To: <93888.rc460502532@nixpkgs.nixlore.dev>
References: <93888@nixpkgs.nixlore.dev> <93888.rc460502532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93888#discussion_r467390980
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  installPhase = ''
> +    make install install-docs $makeFlags
> +  '';
> +
> +  meta = with lib; {
> +    description = "library and utilities for Linux hugepages";
> +    maintainers = with maintainers; [ qyliss ];
> +    license = licenses.lgpl21Only;

Good spot.
