From: "tournemire" <tournemire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino: 0.2.2 -> 0.3.0
Date: Fri, 18 Feb 2022 19:31:53 +0000
Message-ID: <159859.rc810286691@nixpkgs.nixlore.dev>
In-Reply-To: <159859.rc810166846@nixpkgs.nixlore.dev>
References: <159859@nixpkgs.nixlore.dev> <159859.rc810166846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159859#discussion_r810286691
X-GitHub-Login: tournemire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -294,6 +294,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - A new module was added for the [Starship](https://starship.rs/) shell prompt,
>    providing the options `programs.starship.enable` and `programs.starship.settings`.
>  
> +- The [Dino](https://dino.im) XMPP client was updated to 0.3, adding support for audio and video calls.

> Why do we need a changelog entry?

Well, I would like to kindly ask for guidance to determine whether it is needed.

This change: 
- is non breaking
- adds a major feature for the application's users
- is related to a not very widely used application.

What do we do in such case ?

Contributing guidelines are: "Added a release notes entry if the change is major or breaking". This change is indeed not breaking, but it adds a major feature w.r.t. the application's scope. It seemed to me that it's not uncommon for distro releases to highlight such changes in packaged applications, which is why I asked whether a mention in the release notes was relevant.
