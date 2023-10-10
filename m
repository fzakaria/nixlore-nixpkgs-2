From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: vulkan support, et al.
Date: Tue, 10 Oct 2023 21:17:04 +0000
Message-ID: <229149.rc1353434675@nixpkgs.nixlore.dev>
In-Reply-To: <229149.rc1353083715@nixpkgs.nixlore.dev>
References: <229149@nixpkgs.nixlore.dev> <229149.rc1353083715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229149#discussion_r1353434675
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -50,13 +41,10 @@ python3.pkgs.buildPythonApplication {
>    buildInputs = [
>      qtbase
>      glib-networking
> -  ] ++ lib.optionals withMediaPlayback (with gst_all_1; [

> webengine doesn't use these at all, they were only ever used for webkit

Would be nice if the commit message would explain that, seems a bit lacking to me.
