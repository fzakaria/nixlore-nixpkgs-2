From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.sphinxcontrib-sphinxemoji: init at 0.2.0
Date: Tue, 13 Sep 2022 07:27:26 +0000
Message-ID: <145443.rc969247321@nixpkgs.nixlore.dev>
In-Reply-To: <145443.patch.e542abb0ee6f@nixpkgs.nixlore.dev>
References: <145443@nixpkgs.nixlore.dev> <145443.patch.e542abb0ee6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145443#discussion_r969247321
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxemoji/default.nix b/pkgs/development/python-modules/sphinxemoji/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +  postInstall = ''
> +    mkdir -p $out/share/doc/python/$pname
> +    cp -r ./docs/build/html $out/share/doc/python/$pname
> +  '';
> +
> +  propagatedBuildInputs = [ sphinx ];
> +  nativeBuildInputs = [ sphinx ];

```suggestion
  propagatedBuildInputs = [ sphinx ];
  nativeBuildInputs = [ sphinx ];
```
I'm more familiar with putting these two after `src`.
