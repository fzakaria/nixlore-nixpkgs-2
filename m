From: "hadriencaron" <hadriencaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Gaupol application
Date: Sun, 07 May 2023 05:23:42 +0000
Message-ID: <229802.rc1186784778@nixpkgs.nixlore.dev>
In-Reply-To: <229802.rc1186701938@nixpkgs.nixlore.dev>
References: <229802@nixpkgs.nixlore.dev> <229802.rc1186701938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229802#discussion_r1186784778
X-GitHub-Login: hadriencaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gaupol/default.nix b/pkgs/applications/video/gaupol/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    glibcLocales
> +  ];
> +
> +  checkPhase = ''
> +    env HOME=$TEMPDIR  \

Indeed, sorry: bad copy/paste
