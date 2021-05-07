From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: document --fetch-lfs flag
Date: Fri, 07 May 2021 16:56:45 +0000
Message-ID: <121905.c834621171@nixpkgs.nixlore.dev>
In-Reply-To: <121905@nixpkgs.nixlore.dev>
References: <121905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121905#issuecomment-834621171
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I always wondered: Is there a straightforward way to pull in runtime dependencies lazily? A quick hack I sometimes do is wrap a call in `nix-shell`, such that the derivation in question is just a script.
