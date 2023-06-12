From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] mupdf: actually build and install the shared libraries version
Date: Mon, 12 Jun 2023 11:05:18 +0000
Message-ID: <237337.c1587102910@nixpkgs.nixlore.dev>
In-Reply-To: <237337@nixpkgs.nixlore.dev>
References: <237337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237337#issuecomment-1587102910
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason for backport: linking against mupdf is broken with the combination of static libraries + pkg-config files we ship.
