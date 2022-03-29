From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cosmopolitan: refactor
Date: Tue, 29 Mar 2022 23:51:30 +0000
Message-ID: <166277.rc837997816@nixpkgs.nixlore.dev>
In-Reply-To: <166277.patch.9f4b404b5cb1@nixpkgs.nixlore.dev>
References: <166277@nixpkgs.nixlore.dev> <166277.patch.9f4b404b5cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166277#discussion_r837997816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cosmoc/default.nix b/pkgs/development/tools/cosmoc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    printf 'main() { printf("hello world\\n"); }\n' >hello.c
> +    $out/bin/cosmoc hello.c
> +    ./a.out
> +  '';
> +
> +  meta = with lib; {
> +    description = "compiler for Cosmopolitan C programs";
> +    license = licenses.mit;

Missing homepage.
