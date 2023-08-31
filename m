From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.pure: 4.7.0 -> 4.8.0
Date: Thu, 31 Aug 2023 01:34:08 +0000
Message-ID: <252447.rc1311001174@nixpkgs.nixlore.dev>
In-Reply-To: <252447.rc1310972214@nixpkgs.nixlore.dev>
References: <252447@nixpkgs.nixlore.dev> <252447.rc1310972214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252447#discussion_r1311001174
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
> @@ -1,29 +1,21 @@
> [...]
> -  # and https://github.com/pure-fish/pure/pull/275.
> -  doCheck = false;
> -
>    nativeCheckInputs = [ git ];
> -  checkPlugins = [ fishtape ];
> +  checkPlugins = [ fishtape_3 ];
>    checkPhase = ''
> -    # https://github.com/rafaelrinaldi/pure/issues/264

They need to be added manually when you override the default `checkPhase` with custom code.
