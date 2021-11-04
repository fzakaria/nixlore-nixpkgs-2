From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpsxdec: init at 1.05
Date: Thu, 04 Nov 2021 03:36:10 +0000
Message-ID: <144454.rc742514125@nixpkgs.nixlore.dev>
In-Reply-To: <144454.rc742094737@nixpkgs.nixlore.dev>
References: <144454@nixpkgs.nixlore.dev> <144454.rc742094737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144454#discussion_r742514125
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/jpsxdec/default.nix b/pkgs/tools/games/jpsxdec/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    name = pname;
> +    exec = pname;
> +    icon = pname;
> +    comment = description;
> +    desktopName = "jPSXdec";
> +    categories = "AudioVideo;Utility;";
> +  };
> +in

Which part specifically? The problem is `desktopItem`, there's nowhere else to put it, and it needs access to `pname` and `description`.
