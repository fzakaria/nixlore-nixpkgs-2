From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Wed, 13 Oct 2021 12:00:39 +0000
Message-ID: <135966.rc727986434@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc727981127@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc727981127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r727986434
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -105,7 +106,7 @@ let
>            default = [];
>            description = ''
>              List of path(s) to respective plugin(s) which are copied from the 'plugins' directory.
> -            <note><para>These plugins need to be packaged before use, see example.</para></note>
> +            <note><para>These plugins need to be packaged before use, see example. Using something like https://git.helsinki.tools/helsinki-systems/wp4nix may be a better option.</para></note>

Is it fine that I mention the tool from your organization? I'm sorry but I forgot to ask. The original reference to the tool is from @ajs124 in https://github.com/NixOS/nixpkgs/pull/96910
