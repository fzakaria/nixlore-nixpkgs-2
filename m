From: "meatballhat" <meatballhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Tue, 26 Sep 2023 20:42:37 +0000
Message-ID: <255009.rc1337759290@nixpkgs.nixlore.dev>
In-Reply-To: <255009.rc1337136868@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.rc1337136868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1337759290
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -39,11 +40,11 @@ stdenv.mkDerivation rec {
>  
>    mastodonModules = stdenv.mkDerivation {
>      pname = "${pname}-modules";
> -    inherit src version;
> +    inherit src version yarnHash;

We don't! Thank you 🙇🏼
