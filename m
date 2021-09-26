From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Sun, 26 Sep 2021 12:19:56 +0000
Message-ID: <136166.c927296598@nixpkgs.nixlore.dev>
In-Reply-To: <136166@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#issuecomment-927296598
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The differences between this PR and mine:

- This PR performs some code formatting
- This PR removes `postPatch` from the derivation
- The patch files are mostly the same
- My PR adds pipewire support. Adding pipewire is somewhat more difficult than it could be because it introduces a dependency cycle (SDL2 -> pipewire -> ffmpeg -> SDL2). In my PR I override the version of SDL2 used by pipewire but there might be a better solution. More information is in the PR description.

I can change my PR to target staging if that is wanted.
