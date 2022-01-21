From: "CodeLongAndProsper90" <CodeLongAndProsper90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gay: init at 1.2.8
Date: Fri, 21 Jan 2022 00:13:04 +0000
Message-ID: <155541.rc789245881@nixpkgs.nixlore.dev>
In-Reply-To: <155541.rc789054665@nixpkgs.nixlore.dev>
References: <155541@nixpkgs.nixlore.dev> <155541.rc789054665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155541#discussion_r789245881
X-GitHub-Login: CodeLongAndProsper90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/test-colorizes-hello-world.nix b/pkgs/tools/misc/gay/test-colorizes-hello-world.nix
> @@ -0,0 +1,10 @@
> +{ stdenv, gay }:
> +
> +stdenv.mkDerivation {
> +  name = "gay-test-colors-hello-world";
> +  meta.timeout = 10;
> +  buildCommand = ''
> +    echo Hello World | ${gay}/bin/gay | cat -v | grep -v "Hello World"

In retrospect, this is a fairly pointless test, so I've removed it. There's not much that can be tested (other than just comparing outputs).
