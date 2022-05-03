From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix / update pulseview and libsigrok
Date: Tue, 03 May 2022 13:56:54 +0000
Message-ID: <171380.rc863807760@nixpkgs.nixlore.dev>
In-Reply-To: <171380.rc863744901@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev> <171380.rc863744901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380#discussion_r863807760
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -235,6 +235,8 @@ let
>          };
>        } ../hooks/qmake-hook.sh;
>  
> +      inherit stdenv;

Oh, you're right, it's not inside a derivation. (What's causing the big rebuild then?) I'm not sure the best way forward. Just take the rebuild hit?
