From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bukut: init at 0.11
Date: Thu, 20 Jan 2022 22:00:19 +0000
Message-ID: <155783.rc789183140@nixpkgs.nixlore.dev>
In-Reply-To: <155783.rc789182130@nixpkgs.nixlore.dev>
References: <155783@nixpkgs.nixlore.dev> <155783.rc789182130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155783#discussion_r789183140
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bukut/default.nix b/pkgs/applications/misc/bukut/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    natsort
> +    pyperclip
> +    pyxdg
> +  ];
> +
> +  meta = with lib; {
> +    description = "Text user interface for buku bookmark manager";
> +    homepage = "https://github.com/peterjschroeder/bukut";

The project itself doesn't have a license. I can add a comment but the attribute itself seems to be optional.
