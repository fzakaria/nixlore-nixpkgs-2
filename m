From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add ofek
Date: Mon, 07 Mar 2022 05:20:45 +0000
Message-ID: <163088.rc820388130@nixpkgs.nixlore.dev>
In-Reply-To: <163088@nixpkgs.nixlore.dev>
References: <163088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163088#discussion_r820388130
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Modern, extensible Python build backend";
> +    homepage = "https://github.com/ofek/hatch";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ofek ];

a entry for `ofek` has to be added to `./maintainers/maintainer-list.nix`
https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers
the `maintainers: add ofek` commit should be before the init commit

and also please fixup the commits where feedback is addressed so once the pr is merged the history will be clean :)
