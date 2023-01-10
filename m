From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.63 -> 0.3.63
Date: Tue, 10 Jan 2023 15:54:12 +0000
Message-ID: <207895.c1377480125@nixpkgs.nixlore.dev>
In-Reply-To: <207895@nixpkgs.nixlore.dev>
References: <207895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207895#issuecomment-1377480125
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any good ways to disable/remove `libpipewire-module-x11-bell`? I can't seem to find any, and unsure about the best way to disable it using NixOS module system.
Running i3wm, and the bell is just _everywhere_...

Currently I've ended up reverting this commit in my local checkout of nixpkgs.
Guessing that "soon" there will be others with the same complaint, as it is truly, unbearable.
