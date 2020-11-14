From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Sat, 14 Nov 2020 08:45:55 +0000
Message-ID: <102840.rc523395148@nixpkgs.nixlore.dev>
In-Reply-To: <102840.rc522893308@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev> <102840.rc522893308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#discussion_r523395148
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15413,6 +15419,8 @@ in
>  
>      qca-qt5 = callPackage ../development/libraries/qca-qt5 { };
>  
> +    qcsxcad = callPackage ../applications/science/electronics/qcsxcad { };

It doesn't matter if upstream considers it a library or an application, it matters if we have another qt package that uses it as an input. And we do: `appcsxcad` and `openems`.
