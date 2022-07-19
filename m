From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgedb: 2022-06-27 -> 1.2.1
Date: Tue, 19 Jul 2022 00:46:23 +0000
Message-ID: <181838.rc923966421@nixpkgs.nixlore.dev>
In-Reply-To: <181838.rc923432141@nixpkgs.nixlore.dev>
References: <181838@nixpkgs.nixlore.dev> <181838.rc923432141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181838#discussion_r923966421
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
> @@ -17,16 +17,16 @@
> [...]
> +  version = "1.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "edgedb";
>      repo = "edgedb-cli";
> -    rev = "3c65c8bf0a09988356ad477d0ae234182f809b0a";
> -    sha256 = "sha256-UqoRa5ZbPJEHo9wyyygrN1ssorgY3cLw/mMrCDXr4gw=";
> +    rev = "v{version}";

:sweat_smile: Sorry, got distracted and forgot to mess with a hash to trigger a proper rebuild.
