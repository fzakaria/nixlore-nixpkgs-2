From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Fri, 14 Oct 2022 02:53:53 +0000
Message-ID: <195371.rc995291503@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc994068737@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc994068737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r995291503
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qtgreet/default.nix b/pkgs/os-specific/linux/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pixman
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/marcusbritanicus/QtGreet";
> +    description = "Qt based greeter for greetd, to be run under wayfire or similar wlr-based compositors";
> +    maintainers = with maintainers; [ atemu ];
> +    platform = platforms.linux;

Now do something and fix `meta`, because ofBorg is not a human you can convince with 5 minutes of code review.
