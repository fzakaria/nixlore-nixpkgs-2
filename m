From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] key: 2.6.3 -> 2.10.0
Date: Sat, 22 Jan 2022 10:51:42 +0000
Message-ID: <155897.rc790130063@nixpkgs.nixlore.dev>
In-Reply-To: <155897.patch.48a133a0667a@nixpkgs.nixlore.dev>
References: <155897@nixpkgs.nixlore.dev> <155897.patch.48a133a0667a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155897#discussion_r790130063
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
> @@ -1,52 +1,86 @@
> [...]
> +    icon = "key";
> +    comment = meta.description;
> +    desktopName = "KeY";
> +    genericName = "KeY";
> +    categories = "Science;";
> +  };
> +
> +  gradleAction = if stdenv.isDarwin then "assemble" else "build";

could you add a comment with a link to the upstream ticket?
