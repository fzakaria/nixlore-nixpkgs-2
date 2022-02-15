From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: init at 0.3.4
Date: Tue, 15 Feb 2022 16:50:36 +0000
Message-ID: <156699.rc807061522@nixpkgs.nixlore.dev>
In-Reply-To: <156699.rc805434688@nixpkgs.nixlore.dev>
References: <156699@nixpkgs.nixlore.dev> <156699.rc805434688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156699#discussion_r807061522
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/flxzt/rnote";
> +    description = "Simple drawing application to create handwritten notes";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ yrd ];
> +    platforms = platforms.gnu ++ platforms.linux;

Got that from some other app and figured it was rust-specific. But I'll remove it if we don't need it.
