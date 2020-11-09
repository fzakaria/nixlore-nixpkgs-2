From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Mon, 09 Nov 2020 11:13:51 +0000
Message-ID: <102840.rc519730195@nixpkgs.nixlore.dev>
In-Reply-To: <102840.patch.38b041bdf8ee@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev> <102840.patch.38b041bdf8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#discussion_r519730195
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/qtcurve/default.nix b/pkgs/data/themes/qtcurve/default.nix
> @@ -1,32 +1,24 @@
> [...]
> -  inherit version;
> +  version = "1.9.1";
>    src = fetchFromGitHub {
>      owner = "KDE";
>      repo = "qtcurve";
> -    rev = version;
> -    sha256 = "0sm1fza68mwl9cvid4h2lsyxq5svia86l5v9wqk268lmx16mbzsw";
> +    rev = "e534cd04e6acc90c105b492f3fcf99cc6155ba15";

As an alternative to using unstable version you could add the following patch to release https://github.com/KDE/qtcurve/commit/44e2a35ebb164dcab0bad1a9158b1219a3ff6504
