From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Tue, 17 May 2022 15:43:25 +0000
Message-ID: <172032.rc874983039@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc870162923@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc870162923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r874983039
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

> Do you have any blocking concerns?

I don't know if it should be a blocker, but to summarize, I don't understand the meaning of "registering a plugin" when there is no `enable = true;`. It'd be nice to at least rephrase that comment, if you don't want to redesign the API.
