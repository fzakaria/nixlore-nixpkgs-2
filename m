From: "fersilva16" <fersilva16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: 5.15.3 -> 6.1.1
Date: Mon, 09 May 2022 14:25:17 +0000
Message-ID: <170037.rc868074642@nixpkgs.nixlore.dev>
In-Reply-To: <170037.rc867477992@nixpkgs.nixlore.dev>
References: <170037@nixpkgs.nixlore.dev> <170037.rc867477992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170037#discussion_r868074642
X-GitHub-Login: fersilva16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
> @@ -21,13 +21,14 @@ let
> [...]
>        platforms = platforms.all;
>        maintainers = with maintainers; [ abaldeau johnazoidberg ];
>      };
>    };
> -in {
> +in
> +{
>    # Keeping version 4 because version 5 is incompatible for some icons. That

I think so, what about `# Keeping version 4 and 5 because version 6 is incompatible for some icons.`?
