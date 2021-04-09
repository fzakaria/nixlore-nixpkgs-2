From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx: add upstreams examples
Date: Fri, 09 Apr 2021 10:49:12 +0000
Message-ID: <118447.rc610531086@nixpkgs.nixlore.dev>
In-Reply-To: <118447.patch.ac76a05500e0@nixpkgs.nixlore.dev>
References: <118447@nixpkgs.nixlore.dev> <118447.patch.ac76a05500e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118447#discussion_r610531086
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -676,6 +677,14 @@ in
>            Defines a group of servers to use as proxy target.
>          '';
>          default = {};
> +        example = {

May be better to use `literalExample` here: this has better rendering in the manual.
