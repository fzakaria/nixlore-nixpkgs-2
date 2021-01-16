From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-ls: init at 0.67.0
Date: Sat, 16 Jan 2021 11:17:49 +0000
Message-ID: <107424.rc558841819@nixpkgs.nixlore.dev>
In-Reply-To: <107424.patch.3825eb534dc0@nixpkgs.nixlore.dev>
References: <107424@nixpkgs.nixlore.dev> <107424.patch.3825eb534dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107424#discussion_r558841819
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-ls/default.nix b/pkgs/development/tools/jdt-ls/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  buildInputs = [
> +    bash
> +    jdk
> +  ];
> +
> +  installPhase =
> +    let
> +      # There are config_ss_* directories too, use them to run the lightweight

Oh that's a nice thing to note. I wasn't aware. I think it would be OK to only support `config_linux` and `config_mac` to start with, and provide an option to the attrset later on for the lightweight version if someone is looking for it.
