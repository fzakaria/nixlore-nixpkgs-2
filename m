From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.colorize_nicks: init at 27
Date: Wed, 02 Dec 2020 02:39:25 +0000
Message-ID: <105633.rc533857289@nixpkgs.nixlore.dev>
In-Reply-To: <105633.rc533818876@nixpkgs.nixlore.dev>
References: <105633@nixpkgs.nixlore.dev> <105633.rc533818876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105633#discussion_r533857289
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, fetchurl }:

```suggestion
{ pkgs }:
```
Then we can use `pkgs.stdenv`, `pkgs.lib`, `pkgs.fetchurl`?
`</kidding>`

More to the point. Do we have any guidelines as to what to prefer here? I think I prefer the solution present in the PR.
