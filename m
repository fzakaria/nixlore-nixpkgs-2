From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-sharing: init at 0.2.2
Date: Fri, 12 Jan 2024 14:58:42 +0000
Message-ID: <259976.c1889437622@nixpkgs.nixlore.dev>
In-Reply-To: <259976@nixpkgs.nixlore.dev>
References: <259976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259976#issuecomment-1889437622
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me with a similar config to https://github.com/NixOS/nixpkgs/pull/259976#issuecomment-1889116521 (without jack). I'm not sure I like merging it with a very unclear reason for why it does or doesn't work for different people, seeing as there's complaints on both pulse and pipewire, but not enough for me to take a guess at a repro case and debugging myself.

@BenediktBroich regardless of the above, this should be following the by-name scheme now before it can be merged.
