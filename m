From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deepin(artwork): init at 20.8
Date: Fri, 27 Jan 2023 13:29:31 +0000
Message-ID: <212905.rc1088962872@nixpkgs.nixlore.dev>
In-Reply-To: <212905.patch.6af5ac7ba5c6@nixpkgs.nixlore.dev>
References: <212905@nixpkgs.nixlore.dev> <212905.patch.6af5ac7ba5c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212905#discussion_r1088962872
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix b/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-UC3PbqolcCbVrIEDqMovfJ4oeofMUGJag1A6u7X3Ml8=";
> +  };
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  nativeBuildInputs = [ gtk3 xcursorgen ];

Could you make the list one dependency per line? It will make diffs nicer to read and `git blame` easier to use. Same for `makeFlags`.
