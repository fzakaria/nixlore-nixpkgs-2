From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 5.2.0 -> 6.0.1
Date: Fri, 26 Apr 2024 07:40:51 +0000
Message-ID: <245075.c2078813409@nixpkgs.nixlore.dev>
In-Reply-To: <245075@nixpkgs.nixlore.dev>
References: <245075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245075#issuecomment-2078813409
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [zrythm] has been updated to work with rtaudio v6, but is waiting on this package to be updated before our package can be updated

To avoid this "who should be bumped first" situation, maybe the commit(s) with the v6 changes could be applied/reverted based on the rtaudio version? i.e. what https://github.com/NixOS/nixpkgs/pull/246368 tried to do.

> I don't know about the radio packages though.

Most of the failures come from their dependency soapyaudio FTBFS.
