From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 06 Mar 2022 00:50:20 +0000
Message-ID: <160972.rc820163923@nixpkgs.nixlore.dev>
In-Reply-To: <160972.rc820144892@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.rc820144892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r820163923
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -8,8 +8,18 @@
>  , isNixOS ? false
>  
>  , enableXWayland ? true
> +, systemdSupport ? stdenv.isLinux
> +, dbusSupport ? true

(edit)

Sorry, I completely misread your suggested change.

I wish I could get github to give me a git-hash for review suggestions.

I also can't figure out why github randomly renders parts of the suggestion with a dark-red background; does it do this for everybody?

![screenshot-20220305-190841](https://user-images.githubusercontent.com/54836058/156907522-1662509d-89bf-477f-911b-9f17008a9125.png)

Somehow my brain keeps interpreting this as the reviewer saying that they want those things deleted (in this case that would be all the commas, which makes no sense).
