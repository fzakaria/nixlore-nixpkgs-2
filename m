From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solfege: add gdk-pixbuf to nativeBuildInputs
Date: Sat, 03 Dec 2022 10:29:04 +0000
Message-ID: <203892.rc1038760640@nixpkgs.nixlore.dev>
In-Reply-To: <203892.patch.7f35d8a3ac31@nixpkgs.nixlore.dev>
References: <203892@nixpkgs.nixlore.dev> <203892.patch.7f35d8a3ac31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203892#discussion_r1038760640
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/solfege/default.nix b/pkgs/misc/solfege/default.nix
> @@ -25,11 +25,10 @@ buildPythonApplication rec {
>      aclocal
>      autoconf
>    '';
> -

Unrelated (and unwanted?) whitespace change.
