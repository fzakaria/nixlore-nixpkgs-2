From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Wed, 02 Mar 2022 21:06:08 +0000
Message-ID: <162121.rc818101382@nixpkgs.nixlore.dev>
In-Reply-To: <162121.rc818072651@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.rc818072651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r818101382
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-thumbs/default.nix b/pkgs/misc/tmux-plugins/tmux-thumbs/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, mkTmuxPlugin, fetchFromGitHub, thumbs }:
> +let
> +  pname = "tmux-thumbs";
> +  version = "0.7.1";
> +in
> +mkTmuxPlugin {
> +  pluginName = pname;
> +  version = version;

@ghostbuster91 I made a small mistake, I forgot to put the `rec` keyword
