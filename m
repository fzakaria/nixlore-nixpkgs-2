From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: remove fixCmakeFiles
Date: Sun, 23 Jul 2023 22:20:36 +0000
Message-ID: <232522.c1646974094@nixpkgs.nixlore.dev>
In-Reply-To: <232522@nixpkgs.nixlore.dev>
References: <232522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232522#issuecomment-1646974094
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MacPorts and Homebrew (aarch64-darwin) both put stuff in `/opt`. Homebrew (x86_64-darwin) puts stuff in `/usr/local`. The sandbox is not enabled by default on Darwin, so my concern would be that those things could get picked up accidentally without it.
