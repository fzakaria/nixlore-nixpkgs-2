From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FFmpeg 5.0 build fixes
Date: Sat, 12 Feb 2022 12:36:02 +0000
Message-ID: <158226.rc805156783@nixpkgs.nixlore.dev>
In-Reply-To: <158226.rc805155751@nixpkgs.nixlore.dev>
References: <158226@nixpkgs.nixlore.dev> <158226.rc805155751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158226#discussion_r805156783
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -383,6 +383,7 @@ mapAliases ({
>    gmailieer = lieer; # Added 2020-04-19
>    gmic_krita_qt = gmic-qt-krita; # Added 2019-09-07
>    gmvault = throw "gmvault has been removed because it is unmaintained, mostly broken, and insecure"; # Added 2021-03-08
> +  gnash = throw "gnash has been removed; broken and abandoned upstream."; # added 2022-02-06

The switch of ffmpeg default was reverted later, so I assume that's why it isn't broken now.
