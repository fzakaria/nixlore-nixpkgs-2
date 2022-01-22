From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] key: 2.6.3 -> 2.10.0
Date: Sat, 22 Jan 2022 12:50:03 +0000
Message-ID: <155897.rc790139665@nixpkgs.nixlore.dev>
In-Reply-To: <155897.rc790130063@nixpkgs.nixlore.dev>
References: <155897@nixpkgs.nixlore.dev> <155897.rc790130063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155897#discussion_r790139665
X-GitHub-Login: FliegendeWurst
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

There is no ticket, I only sent an email. I didn't find a public bug tracker. I'll add the comment again, it was removed in one of the rebases..
