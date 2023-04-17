From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtmqtt: init mdule at 6.5.0
Date: Mon, 17 Apr 2023 11:32:52 +0000
Message-ID: <226606.rc1168551479@nixpkgs.nixlore.dev>
In-Reply-To: <226606.rc1168395465@nixpkgs.nixlore.dev>
References: <226606@nixpkgs.nixlore.dev> <226606.rc1168395465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226606#discussion_r1168551479
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
> @@ -115,6 +115,14 @@
>        name = "qtmultimedia-everywhere-src-6.4.3.tar.xz";
>      };
>    };
> +  qtmqtt = {

Shouldn't the build fail on version mismatch? That way we can easily catch it with nixpkgs-review.
