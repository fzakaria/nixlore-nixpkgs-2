From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: 5.15.3 -> 6.1.1
Date: Sun, 08 May 2022 11:41:16 +0000
Message-ID: <170037.rc867477992@nixpkgs.nixlore.dev>
In-Reply-To: <170037.patch.3fd5f63834b6@nixpkgs.nixlore.dev>
References: <170037@nixpkgs.nixlore.dev> <170037.patch.3fd5f63834b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170037#discussion_r867477992
X-GitHub-Login: bobby285271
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

Not sure, shall we update this comment to also mention version 6?
