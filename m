From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 10:38:27 +0000
Message-ID: <224366.c1495736800@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1495736800
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is now an official sync server provided by Anki but it has worse backwards compatibility and is difficult to package for nix.

Fortunately, we actually do end up with that (`anki --syncserver`) packaged and working once #221229 merges!

On the rest, I agree with you. The official one is better if that's good enough for users of the module.
I personally don't run my own sync server, and so I don't have any data-point at all on whether one or the other is sufficient.
