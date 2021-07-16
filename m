From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-lsp-black: init at 1.0.0
Date: Fri, 16 Jul 2021 08:04:42 +0000
Message-ID: <130327.rc671049215@nixpkgs.nixlore.dev>
In-Reply-To: <130327.patch.5bcc3d05ba6c@nixpkgs.nixlore.dev>
References: <130327@nixpkgs.nixlore.dev> <130327.patch.5bcc3d05ba6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130327#discussion_r671049215
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = [ black toml python-lsp-server ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/python-lsp/python-lsp-black";
> +    description = "python-lsp-server plugin that adds support to black autoformatter";
> +    license = licenses.mit;
> +    maintainers = [ yourfavouriteuncle ];

you need to add yourself in the maintainers list
