From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Sat, 02 Jan 2021 12:38:25 +0000
Message-ID: <105815.rc550877958@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550478089@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550478089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r550877958
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -141,12 +178,25 @@ let
> [...]
> +          $out/bin/graalpython -c 'print(1 + 1)'
> +          $out/bin/ruby -e 'puts(1 + 1)'
> +          $out/bin/node -e 'console.log(1 + 1)'
> +
> +          echo '1 + 1' | $out/bin/graalpython
> +          echo '1 + 1' | $out/bin/irb
> +          echo '1 + 1' | $out/bin/node -i
> +          echo '1 + 1' | $out/bin/jshell

Thanks, fixed!
