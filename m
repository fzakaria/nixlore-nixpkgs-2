From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-mktiupgrade: init at 1.1.6
Date: Wed, 14 Oct 2020 13:57:00 +0000
Message-ID: <99374.rc504699262@nixpkgs.nixlore.dev>
In-Reply-To: <99374.patch.f8ca1bebdf8d@nixpkgs.nixlore.dev>
References: <99374@nixpkgs.nixlore.dev> <99374.patch.f8ca1bebdf8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99374#discussion_r504699262
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/mktiupgrade/default.nix b/pkgs/development/tools/knightos/mktiupgrade/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage    = "https://knightos.org/";
> +    description = "Packages KnightOS distribution files into a ROM";
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ siraben ];

`platforms` is missing.
