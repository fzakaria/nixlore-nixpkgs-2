From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wxPython_4_0: fix build on aarch64-darwin
Date: Thu, 27 Oct 2022 01:31:59 +0000
Message-ID: <195670.rc1006322072@nixpkgs.nixlore.dev>
In-Reply-To: <195670.rc1006027410@nixpkgs.nixlore.dev>
References: <195670@nixpkgs.nixlore.dev> <195670.rc1006027410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195670#discussion_r1006322072
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK30.nix b/pkgs/development/libraries/wxwidgets/wxGTK30.nix
> @@ -1,29 +1,37 @@
>  { lib
>  , stdenv
> +, expat
>  , fetchFromGitHub
>  , gst_all_1
> +, withGtk2 ? true

In the meantime, I'm pretty sure that we can drop GTK2 from wxGTK31 after #194682.
