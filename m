From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mopidy-scrobbler: init at 2.0.1
Date: Thu, 31 Dec 2020 16:04:24 +0000
Message-ID: <107993.rc550515701@nixpkgs.nixlore.dev>
In-Reply-To: <107993.patch.c3920418a566@nixpkgs.nixlore.dev>
References: <107993@nixpkgs.nixlore.dev> <107993.patch.c3920418a566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107993#discussion_r550515701
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
> @@ -40,6 +40,7 @@ let
>  
>      mopidy-tunein = callPackage ./tunein.nix { };

The `callPackage` addition should also be sorted.
