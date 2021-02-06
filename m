From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sat, 06 Feb 2021 11:22:22 +0000
Message-ID: <112110.rc571416849@nixpkgs.nixlore.dev>
In-Reply-To: <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev> <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#discussion_r571416849
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ht-rust/default.nix b/pkgs/tools/networking/ht-rust/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "Yet another HTTPie clone in Rust";
> +    homepage = "https://github.com/ducaale/ht";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.payas ];
> +    platforms = platforms.all;

This can be removed as it's the default as far as I know.
