From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use args ? attr for passthru (closes #94246)
Date: Fri, 14 Aug 2020 23:22:41 +0000
Message-ID: <94251.rc470902753@nixpkgs.nixlore.dev>
In-Reply-To: <94251.patch.612f3324c918@nixpkgs.nixlore.dev>
References: <94251@nixpkgs.nixlore.dev> <94251.patch.612f3324c918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94251#discussion_r470902753
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -59,14 +59,14 @@ in
>  , benchmarkDepends ? [], benchmarkHaskellDepends ? [], benchmarkSystemDepends ? [], benchmarkFrameworkDepends ? []
>  , testTarget ? ""

btw. why don‘t you change other lines, like this one, too?
