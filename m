From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writePSQLFile: init
Date: Tue, 13 Sep 2022 17:05:29 +0000
Message-ID: <191090.rc969881997@nixpkgs.nixlore.dev>
In-Reply-To: <191090.patch.f5b69b0b8b47@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev> <191090.patch.f5b69b0b8b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090#discussion_r969881997
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -250,6 +250,39 @@ rec {
> [...]
> +   *   name = "my-file";
> +   *   runtimeInputs = [ curl w3m ];
> +   *   text = ''
> +   *     curl -s 'https://nixos.org' | w3m -dump -T text/html
> +   *    '';
> +   * }
> +  */
> +  writeSQL = name: text:

was the name supposed to be `writePSQL`?
