From: "invokesus" <invokesus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Thu, 21 Jan 2021 13:58:13 +0000
Message-ID: <110336.rc561900358@nixpkgs.nixlore.dev>
In-Reply-To: <110336.rc561886449@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.rc561886449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561900358
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/remctl/default.nix b/pkgs/tools/networking/remctl/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postInstall = ''
> +    cp -R perl $perlsrc
> +    cp -R tests/tap/perl/Test $perlsrc/t/lib
> +    cp -R python $pythonsrc
> +  '';
> +
> +  meta = with lib; {
> +    description = "https://www.eyrie.org/~eagle/software/remctl";

Thanks for catching that. Pasted in the wrong thing.
