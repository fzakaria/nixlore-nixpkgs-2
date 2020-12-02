From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: TeX Live to CommonMark
Date: Wed, 02 Dec 2020 16:32:21 +0000
Message-ID: <105270.rc534308613@nixpkgs.nixlore.dev>
In-Reply-To: <105270.patch.52bac64c890a@nixpkgs.nixlore.dev>
References: <105270@nixpkgs.nixlore.dev> <105270.patch.52bac64c890a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105270#discussion_r534308613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -0,0 +1,128 @@
> [...]
> +  ```
> +
> +- You can list packages e.g. by `nix repl`.
> +
> +  ```ShellSession
> +  $ nix repl
> +  nix-repl> :l <nixpkgs>
> +  nix-repl> texlive.collection-[TAB]

Previously, we had a tab key symbol here (though it does not seem to be properly styled in the [current stylesheet](https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive-users-guide)). Not sure if we should try to add it.

Otherwise, the diff looks fine and should be ready to merge after squash.
