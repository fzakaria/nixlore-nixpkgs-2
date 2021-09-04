From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] citra 2020-12-07 -> 2021-06-22
Date: Sat, 04 Sep 2021 18:52:33 +0000
Message-ID: <128541.c913021634@nixpkgs.nixlore.dev>
In-Reply-To: <128541@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541#issuecomment-913021634
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If audio is still broken unless sdl2 is selected, I believe it's because alsa-lib is a missing dependency.

https://github.com/NixOS/nixpkgs/pull/83193#issue-586039373
https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-618080004
