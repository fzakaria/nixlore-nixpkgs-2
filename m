From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: remove overrideScope'
Date: Wed, 09 Aug 2023 09:41:45 +0000
Message-ID: <245905.rc1288226645@nixpkgs.nixlore.dev>
In-Reply-To: <245905.patch.f6a944e359f3@nixpkgs.nixlore.dev>
References: <245905@nixpkgs.nixlore.dev> <245905.patch.f6a944e359f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245905#discussion_r1288226645
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -329,9 +329,6 @@ let
>          propagatedBuildInputs = [ self.qtbase.dev buildPackages.makeBinaryWrapper ]
>            ++ lib.optional stdenv.isLinux self.qtwayland.dev;
>        } ../hooks/wrap-qt-apps-hook.sh;
> -    } // lib.optionalAttrs config.allowAliases {
> -      # remove before 23.11

@lelgenio any idea what was the purpose of this comment? Maybe @ttuegel ?
