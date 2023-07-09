From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diffoscope: cleanup, improve lint-missing-tool
Date: Sun, 09 Jul 2023 21:23:03 +0000
Message-ID: <241538.rc1257543916@nixpkgs.nixlore.dev>
In-Reply-To: <241538.rc1257252772@nixpkgs.nixlore.dev>
References: <241538@nixpkgs.nixlore.dev> <241538.rc1257252772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241538#discussion_r1257543916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -169,55 +168,50 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -      androguard
> -      binwalk
> -      guestfs
> -      h5py
> -      pdfminer-six
> -    ])
> -    # oggvideotools is broken on Darwin, please put it back when it will be fixed?
> -    ++ lib.optionals stdenv.isLinux [ oggvideotools ]

I got the same thought a while ago, so I added a comment so that this does not happen a third time.
