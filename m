From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: init at 5.3.1
Date: Mon, 25 Sep 2023 14:16:00 +0000
Message-ID: <256615.c1733801325@nixpkgs.nixlore.dev>
In-Reply-To: <256615@nixpkgs.nixlore.dev>
References: <256615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256615#issuecomment-1733801325
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange TLDR: I am all for building from source, but I am afraid considering the risks it would likely take months of my effort for this, so I do not see myself trying for now, maybe if I have spare time in the future as this is an app I will be using very much.

Longer: that would probably involve some complex build-process involving gradle for Kotlin, besides considering this mono-repo with sharing code for multi-plataform https://github.com/simplex-chat/simplex-chat/tree/stable/apps/multiplatform... and from experience from last years trying, JVM builders are little to no supported on Nix/Nixpkgs, plus a ton of issues with JVM-based software. So in my experience, it is not worth the risk of such effort trying to package it to end up in failure (which happened with me multiple times with JVM-based software).

If this is an issue, I can close the PR and just keep in my own personal derivations.
