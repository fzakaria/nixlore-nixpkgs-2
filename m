From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] static-web-server: init at 2.14.1
Date: Sun, 18 Dec 2022 16:36:28 +0000
Message-ID: <206662.rc1051630519@nixpkgs.nixlore.dev>
In-Reply-To: <206662.rc1051544242@nixpkgs.nixlore.dev>
References: <206662@nixpkgs.nixlore.dev> <206662.rc1051544242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206662#discussion_r1051630519
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/static-web-server/default.nix b/pkgs/servers/static-web-server/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    # TODO: investigate why these tests fail
> +    "--skip=tests::handle_byte_ranges_if_range_too_old"
> +    "--skip=tests::handle_not_modified"
> +    "--skip=handle_precondition"
> +  ];
> +
> +  meta = with lib; {
> +    description = "An asynchronus web server for static files-serving.";

thanks, fixed it
