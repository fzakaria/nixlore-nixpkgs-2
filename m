From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Thu, 24 Mar 2022 12:44:41 +0000
Message-ID: <165125.c1077588892@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1077588892
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean the library provided by the `libpulseaudio` package is already contained in the `pulseaudio` package, no? So there is no point in having it twice in pipewire. While you are right that the disk space question is likely negligible, it still does still ever so slightly add to the closure size. But more importantly it makes maintaining the pipewire package more confusing to have two almost-but-not-quite identical dependencies.
