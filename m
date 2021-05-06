From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 09:47:50 +0000
Message-ID: <121896.rc627269923@nixpkgs.nixlore.dev>
In-Reply-To: <121896@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627269923
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -241,6 +246,7 @@ let
>      platformCompat
>      stdenvAdapters
>      trivialBuilders
> +    testUtilities

Do we really need another layer for this?
It seems like this could be added to `trivialBuilders` instead.
