From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:48:51 +0000
Message-ID: <128189.rc659216701@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659205971@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659205971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659216701
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nats.nix b/nixos/tests/nats.nix
> @@ -0,0 +1,66 @@
> [...]
> +        inherit port;
> +        enable = true;
> +        host = "0.0.0.0";
> +        settings = {
> +          authorization = {
> +            users = [{
> +              user = username;
> +              inherit password;

Understood. If you don't have any ideas I suggest leaving as you have it now.

:+1:
