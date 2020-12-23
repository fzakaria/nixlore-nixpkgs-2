From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: add `jackSession` option
Date: Wed, 23 Dec 2020 18:18:33 +0000
Message-ID: <105382.rc548110554@nixpkgs.nixlore.dev>
In-Reply-To: <105382.patch.c25347d89ef5@nixpkgs.nixlore.dev>
References: <105382@nixpkgs.nixlore.dev> <105382.patch.c25347d89ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105382#discussion_r548110554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qjackctl/default.nix b/pkgs/applications/audio/qjackctl/default.nix
> @@ -22,7 +26,10 @@ mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
