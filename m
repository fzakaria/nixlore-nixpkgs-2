From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Mon, 17 Apr 2023 14:28:31 +0000
Message-ID: <223593.rc1168797520@nixpkgs.nixlore.dev>
In-Reply-To: <223593.rc1167991408@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev> <223593.rc1167991408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#discussion_r1168797520
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
> @@ -0,0 +1,34 @@
> [...]
> +    # Python community edition
> +    nativeBuildInputs = [ autoPatchelfHook ];
> +    buildInputs = [ stdenv.cc.cc.lib ];
> +  };
> +  "8182" = {
> +    # Rust
> +    nativeBuildInputs = [ autoPatchelfHook ];
> +    commands = ''

should be done, I built all the IDEs with the rust plugin but I might've missed something, lmk if the change breaks your copilot setup
