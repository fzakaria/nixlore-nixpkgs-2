From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-ident: switch to python3 interpreter
Date: Thu, 30 Jul 2020 11:01:55 +0000
Message-ID: <92912.rc462918887@nixpkgs.nixlore.dev>
In-Reply-To: <92912.rc462906463@nixpkgs.nixlore.dev>
References: <92912@nixpkgs.nixlore.dev> <92912.rc462906463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92912#discussion_r462918887
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssh-ident/default.nix b/pkgs/tools/networking/ssh-ident/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation {
>      mkdir -p $out/bin
>      install -m 755 ssh-ident $out/bin/ssh-ident
>      wrapProgram $out/bin/ssh-ident \
> -      --prefix PATH : "${python}/bin/python"
> +      --prefix PATH : "${python3}/bin/python"

so yeah, `$(python3.interpreter}`
