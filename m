From: "isti115" <isti115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 4.0 -> 4.0.1
Date: Sat, 31 Jul 2021 14:08:09 +0000
Message-ID: <130738.c890354155@nixpkgs.nixlore.dev>
In-Reply-To: <130738@nixpkgs.nixlore.dev>
References: <130738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130738#issuecomment-890354155
X-GitHub-Login: isti115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bfortz Hmm, there's something very strange going on here.
At first I thought that there was a local configuration error on my machine, because the app launched just fine for me, but crashed when I tried to switch audio engine, which I assumed was due to the fact that I don't have proper Jack set up on my NixOS box, just pipewire. Since I am very busy currently (doing PhD research, renovating a flat and getting married soon :upside_down_face:), I haven't yet started digging into it, but [4 days after your comment...] I have finally found some time and tested it on my laptop, which has Arch and proper Jack set up (That's what I've been mostly using for playing music, as it's portable.), with Nix as a package manager and 4.0.1 crashes instantly with multiple error messages, one of them being the same as you have mentioned.
Searching for it a little bit I have found this related issue, which describes a delayed crash on gentoo: https://github.com/gentoo-audio/audio-overlay/issues/474
