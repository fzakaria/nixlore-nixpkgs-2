From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] validator-nu: init at 22.9.29
Date: Sat, 24 Dec 2022 22:58:18 +0000
Message-ID: <207620.rc1056880265@nixpkgs.nixlore.dev>
In-Reply-To: <207620.patch.b7b0bb1aef44@nixpkgs.nixlore.dev>
References: <207620@nixpkgs.nixlore.dev> <207620.patch.b7b0bb1aef44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207620#discussion_r1056880265
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/validator-nu/default.nix b/pkgs/tools/text/validator-nu/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      --add-flags "-jar '$out/share/java/vnu.jar'"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Helps you catch problems in your HTML/CSS/SVG";
> +    homepage = "https://validator.github.io/validator/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ andresk ];

Thank you for your contribution :)

Please add yourself into the maintainer list (`maintainers/maintainer-list.nix`) by adding an additional commit to this PR
