From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Mon, 11 Apr 2022 12:43:40 +0000
Message-ID: <166334.rc847284357@nixpkgs.nixlore.dev>
In-Reply-To: <166334.rc840951661@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.rc840951661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r847284357
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -48,22 +48,14 @@ stdenv.mkDerivation {
> [...]
>      ./docbook2texi.patch
>      ./git-sh-i18n.patch
> -    ./ssh-path.patch
>      ./git-send-email-honor-PATH.patch
>      ./installCheck-path.patch
>    ];
>  
>    postPatch = ''

Thanks. I think this is a good tradeoff.
