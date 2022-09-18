From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Sun, 18 Sep 2022 06:30:11 +0000
Message-ID: <191718.rc973667899@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r973667899
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -40,9 +40,9 @@ rec {
>      '';
>  
>    # for compatibility, deprecated
> -  extractType1 = extract;
> -  extractType2 = extract;
> -  wrapType1 = wrapType2;
> +  extractType1 = builtins.trace "appimageTools.extractType1 is an deprecated alias to appimageTools.extractType2!" extractType2;

"an deprecated" -> "a deprecated" (and same below).
