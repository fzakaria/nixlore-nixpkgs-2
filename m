From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce the closure size of various qt6 packages
Date: Sat, 31 Dec 2022 11:31:02 +0000
Message-ID: <208440.rc1059630821@nixpkgs.nixlore.dev>
In-Reply-To: <208440.patch.753da128bd2c@nixpkgs.nixlore.dev>
References: <208440@nixpkgs.nixlore.dev> <208440.patch.753da128bd2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208440#discussion_r1059630821
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
> @@ -11,5 +11,4 @@ qtModule {
>    qtInputs = [ qtbase qtdeclarative qtsvg ];
>    propagatedBuildInputs = [ hunspell ];
>    nativeBuildInputs = [ pkg-config ];
> -  outputs = [ "out" ];

I'm confused, how does this add a dev output?
