From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sun, 08 Jan 2023 12:31:45 +0000
Message-ID: <208752.rc1064135063@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1064134169@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1064134169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064135063
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,69 @@
> [...]
> +    qtwayland
> +    qtwebsockets
> +    qtx11extras
> +    qtxmlpatterns
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/bin/${appname} $out/bin/${pname}

I don't think so. I just added the symlink since I think it is just beneficial to have a lowercase binary in the path as well.
What do you think? A simple symlink shouldn't hurt, right?
