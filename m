From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: use system jemalloc
Date: Sat, 15 Jul 2023 14:04:03 +0000
Message-ID: <243398.c1636777828@nixpkgs.nixlore.dev>
In-Reply-To: <243398@nixpkgs.nixlore.dev>
References: <243398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243398#issuecomment-1636777828
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  IIRC Redis uses a custom jemalloc for active defragmentation, which is experimental and disabled by default; but some people might rely on it.

Added an option to switch back to vendored jemalloc, and added a release notes entry describing this.
