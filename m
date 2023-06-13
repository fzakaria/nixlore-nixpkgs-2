From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Tue, 13 Jun 2023 01:14:50 +0000
Message-ID: <234122.rc1227401109@nixpkgs.nixlore.dev>
In-Reply-To: <234122.rc1226982742@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev> <234122.rc1226982742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#discussion_r1227401109
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -34,6 +34,8 @@ mkDerivation rec {
>      })
>    ];
>  
> +  sandboxProfile = qtbase.__sandboxProfile;

I’ll add a comment to qtpass as well.
