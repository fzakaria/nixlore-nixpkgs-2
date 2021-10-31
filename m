From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Qt 5.15.3
Date: Sun, 31 Oct 2021 12:46:39 +0000
Message-ID: <143852.rc739805855@nixpkgs.nixlore.dev>
In-Reply-To: <143852.patch.940e66891492@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev> <143852.patch.940e66891492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852#discussion_r739805855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/patches.nix b/pkgs/development/libraries/qt-5/5.15/patches.nix
> @@ -0,0 +1,43 @@
> +{
> +qt3d = {name="qt3d-5.15.patch";url="https://invent.kde.org/qt/qt/qt3d.git";fromRev="34171b1d99f55fde1627df3c57eed50480ab2ae7";toRev="7edec6e014de27b9dd03f63875c471aac606a918";sha256="12hrq0arwhfk8blqjrb24rcka9cy2asg0mpfck63khcmjhqyaic9";};

It would be nice if we could preserve the format or at least add a little white space to make further changes/reviews easier.
