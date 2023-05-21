From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didder: init at 1.2.0
Date: Sun, 21 May 2023 07:36:18 +0000
Message-ID: <226940.rc1199713400@nixpkgs.nixlore.dev>
In-Reply-To: <226940.patch.8eec5afb8cc3@nixpkgs.nixlore.dev>
References: <226940@nixpkgs.nixlore.dev> <226940.patch.8eec5afb8cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226940#discussion_r1199713400
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/didder/default.nix b/pkgs/tools/graphics/didder/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/share/man/man1
> +    gzip -c didder.1 > $out/share/man/man1/didder.1.gz
> +  '';
> +
> +  meta = src.meta // {
> +    description =
> +      "An extensive, fast, and accurate command-line image dithering tool";
> +    license = lib.licenses.gpl3;

gpl3Only
