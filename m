From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {jesec,rakshasa}-rtorrent: allow passthrough of dependency.
Date: Thu, 23 Jun 2022 21:54:05 +0000
Message-ID: <178805.c1164916805@nixpkgs.nixlore.dev>
In-Reply-To: <178805@nixpkgs.nixlore.dev>
References: <178805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178805#issuecomment-1164916805
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's certainly possible that I need my own derivation of libtorrent, or maybe I supply it as part of the workspace and set the cmake path myself.

However that shouldn't preclude using the libtorrent version that's packaged if I'm trying to patch the packaged version of rtorrent.
