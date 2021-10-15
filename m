From: "GustavoPeredo" <GustavoPeredo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Fri, 15 Oct 2021 13:35:29 +0000
Message-ID: <141583.rc729824578@nixpkgs.nixlore.dev>
In-Reply-To: <141583.rc729818321@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.rc729818321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r729824578
X-GitHub-Login: GustavoPeredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -94,6 +100,23 @@ stdenv.mkDerivation rec {
>      "sysconfdir=${placeholder "out"}/etc/conf.d"
>      "localstatedir=."
>    ];
> +=======

Yes :( :(, I'm fixing it right now
