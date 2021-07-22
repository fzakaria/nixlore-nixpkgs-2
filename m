From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Thu, 22 Jul 2021 20:17:07 +0000
Message-ID: <130827.rc675133119@nixpkgs.nixlore.dev>
In-Reply-To: <130827.rc674392865@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev> <130827.rc674392865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#discussion_r675133119
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -52,16 +52,20 @@ in mkDerivation rec {
>    dontWrapGApps = true;
>    dontWrapQtApps = true;
>  
> -  nativeBuildInputs = [ pkg-config cmake ninja python3 wrapGAppsHook wrapQtAppsHook removeReferencesTo ];
> +  nativeBuildInputs = [
> +    pkg-config cmake ninja python3 wrapGAppsHook wrapQtAppsHook removeReferencesTo

Removed.
