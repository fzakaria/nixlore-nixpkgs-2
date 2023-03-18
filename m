From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: assorted KDE-related updates and cleanups
Date: Sat, 18 Mar 2023 17:08:11 +0000
Message-ID: <221839.rc1141059848@nixpkgs.nixlore.dev>
In-Reply-To: <221839.rc1141056819@nixpkgs.nixlore.dev>
References: <221839@nixpkgs.nixlore.dev> <221839.rc1141056819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221839#discussion_r1141059848
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kirigami-addons/default.nix b/pkgs/development/libraries/kirigami-addons/default.nix
> @@ -12,14 +12,14 @@
>  
>  mkDerivation rec {
>    pname = "kirigami-addons";
> -  version = "0.6";
> +  version = "0.7.2";

Don't take this as a task to do by yourself. I've just listed all apps directly depending on it. I'll try to test this PR soon~ish, and see if it is all good for those.

 - [x] neochat
 - [x] tokodon         
 - [x] alligator
 - [x] angelfish
 - [x] kalendar
 - [x] kasts
 - [x] kclock
 - [x] krecorder
 - [x] ktrip
 - [x] kweather
 - [x] plasma-dialer
 - [x] plasma-phonebook
 - [x] plasma-settings
 - [x] qmlkonsole
 - [x] spacebar
