From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides.nix: add gtk-sys (gtk3)
Date: Fri, 13 Jan 2023 18:33:49 +0000
Message-ID: <190610.c1382232627@nixpkgs.nixlore.dev>
In-Reply-To: <190610@nixpkgs.nixlore.dev>
References: <190610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190610#issuecomment-1382232627
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Also, would you mind sticking to at most one commit per crate? The commits are a bit noisy to read through when they go back and redo earlier commits. Thanks!)

Sorry about that.  These came about piecemeal when I managed to get `gtk4-rs` working in `crate2nix` for [`nix-garta`](https://git.sr.ht/~amjoseph/nix-garta).  I should have just kept pushing more commits onto a single PR.

> Seems like now gobject-sys is failing before it even gets to the crates here.

Investigating.
