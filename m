From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Wed, 18 May 2022 08:47:04 +0000
Message-ID: <172032.rc875634148@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc870162923@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc870162923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r875634148
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -39,6 +39,7 @@ lib.makeExtensible (self: {
>        hash = "sha256-yWwxYSzSSmx2UfCn0EBH23hQGZKSRn/c8ryvxLUeHdM=";
>      };
>      pluginOverrides = {
> +      # unstable has a new plugin, so we register it here.

> IOW: Setting to `true` just makes it disobey `disableAllPlugins` and force-enables it.

I understand now :) Thanks for the explanation.
