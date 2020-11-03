From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Tue, 03 Nov 2020 19:49:22 +0000
Message-ID: <102306.rc516916796@nixpkgs.nixlore.dev>
In-Reply-To: <102306.patch.a7d7f2545287@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.patch.a7d7f2545287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r516916796
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -107,7 +107,7 @@ with frameworks; with libs; {
>    Tcl                     = [];
>    VideoDecodeAcceleration = [ CoreVideo ];
>    VideoToolbox            = [ CoreMedia CoreVideo ];

Notice typo in the commit message `s/applw/apple/`
