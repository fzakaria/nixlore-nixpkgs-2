From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Fri, 26 Aug 2022 10:11:59 +0000
Message-ID: <188354.rc955891235@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc955757064@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc955757064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r955891235
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,24 @@
> [...]
>  
> +  # find: String -> Path -> [ Path ]
> +  #
> +  # Given a suffix and directory, return a filtered list containing the full
> +  # path to all files matching the given suffix recursively.
> +  #
> +  # Example:
> +  #   find ".csv" "${glibc.dev}/include/protocols"

Ah derp. I had been using this for CSVs and copy pasted my example, lol. Thank you!
