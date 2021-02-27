From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: 3.7.3 -> 3.7.4
Date: Sat, 27 Feb 2021 18:10:37 +0000
Message-ID: <114556.rc584169192@nixpkgs.nixlore.dev>
In-Reply-To: <114556.rc584113566@nixpkgs.nixlore.dev>
References: <114556@nixpkgs.nixlore.dev> <114556.rc584113566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114556#discussion_r584169192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -3,82 +3,77 @@
> [...]
> -    "aiohttp_request_coroutine"
> -    "server_close_keepalive_connection"
> -    "connector"
> -    "client_disconnect"
> -    "handle_keepalive_on_closed_connection"
> -    "proxy_https_bad_response"
> -    "partially_applied_handler"
> -    "middleware"

You could cherry-pick the change on master.
