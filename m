From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Qt: Do not require mkDerivation
Date: Mon, 18 Jan 2021 19:48:17 +0000
Message-ID: <108888.rc559768939@nixpkgs.nixlore.dev>
In-Reply-To: <108888.patch.13e3ec0d58a5@nixpkgs.nixlore.dev>
References: <108888@nixpkgs.nixlore.dev> <108888.patch.13e3ec0d58a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108888#discussion_r559768939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -22,6 +22,7 @@
>    libGL,
>    buildExamples ? false,
>    buildTests ? false,
> +  debug ? false,
>    developerBuild ? false,

What is the difference between debug and developerBuild?
