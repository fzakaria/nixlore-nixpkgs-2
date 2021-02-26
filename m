From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: disable asm on aarch64-darwin
Date: Fri, 26 Feb 2021 19:47:49 +0000
Message-ID: <113751.c786858089@nixpkgs.nixlore.dev>
In-Reply-To: <113751@nixpkgs.nixlore.dev>
References: <113751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113751#issuecomment-786858089
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like maybe we don't need `libglvnd` on macsOS to begin with? See:

* https://gitlab.freedesktop.org/glvnd/libglvnd/-/issues/216#note_820736
