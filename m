From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.56 -> 0.3.57
Date: Sun, 04 Sep 2022 16:55:04 +0000
Message-ID: <189591.r1095693059@nixpkgs.nixlore.dev>
In-Reply-To: <189591@nixpkgs.nixlore.dev>
References: <189591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189591#pullrequestreview-1095693059
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not particularly enthusiastic about having openssl both in native and build dependencies but libcamera does not seem to build without both so it is what it is.

As for actual functionality, everything seems fine based on rebuilding my desktop with this PR applied and playing random stuff in firefox, tauon and mpv.
