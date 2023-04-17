From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtmqtt: init mdule at 6.5.0
Date: Mon, 17 Apr 2023 18:45:51 +0000
Message-ID: <226606.rc1169142519@nixpkgs.nixlore.dev>
In-Reply-To: <226606.rc1168395465@nixpkgs.nixlore.dev>
References: <226606@nixpkgs.nixlore.dev> <226606.rc1168395465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226606#discussion_r1169142519
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
> @@ -115,6 +115,14 @@
>        name = "qtmultimedia-everywhere-src-6.4.3.tar.xz";
>      };
>    };
> +  qtmqtt = {

You are right. The build of this package should fail. I thought that there is no package using this one yet, and thus, nothing will be built against it, but you are correct that the build of this package should fail if built on a newer version of Qt.
