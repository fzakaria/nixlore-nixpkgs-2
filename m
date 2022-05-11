From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Wed, 11 May 2022 10:58:49 +0000
Message-ID: <172032.rc870162923@nixpkgs.nixlore.dev>
In-Reply-To: <172032.patch.ddf809d7805e@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.patch.ddf809d7805e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r870162923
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

I don't understand, if you register it, why don't you also `enable = true;`, like in the examples from the comment above?
