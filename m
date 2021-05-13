From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrap: init at 0.3.1
Date: Thu, 13 May 2021 06:34:48 +0000
Message-ID: <121563.rc631598747@nixpkgs.nixlore.dev>
In-Reply-To: <121563.rc631402620@nixpkgs.nixlore.dev>
References: <121563@nixpkgs.nixlore.dev> <121563.rc631402620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121563#discussion_r631598747
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/wrap/default.nix b/pkgs/tools/text/wrap/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/wrap --prefix XDG_DATA_DIRS : ${courier-prime}/share/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Fountain export tool with some extras";
> +    homepage = "https://github.com/Wraparound/wrap";
> +    license = licenses.gpl3;

https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
