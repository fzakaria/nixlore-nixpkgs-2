From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Sun, 11 Jun 2023 16:19:21 +0000
Message-ID: <237199.c1586235877@nixpkgs.nixlore.dev>
In-Reply-To: <237199@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#issuecomment-1586235877
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually nevermind, it was noticed (see the last few comments on the PR), but fixed by adding the transitive dependencies to downstream packages, which was the wrong fix. Ugh.

https://github.com/NixOS/nixpkgs/pull/103727 & https://github.com/NixOS/nixpkgs/issues/103723
