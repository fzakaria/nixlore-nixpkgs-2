From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: vulkan support, et al.
Date: Tue, 10 Oct 2023 18:26:46 +0000
Message-ID: <229149.rc1353099206@nixpkgs.nixlore.dev>
In-Reply-To: <229149.rc1353083715@nixpkgs.nixlore.dev>
References: <229149@nixpkgs.nixlore.dev> <229149.rc1353083715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229149#discussion_r1353099206
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -50,13 +41,10 @@ python3.pkgs.buildPythonApplication {
>    buildInputs = [
>      qtbase
>      glib-networking
> -  ] ++ lib.optionals withMediaPlayback (with gst_all_1; [

webengine doesn't use these at all, they were only ever used for webkit
