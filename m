From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: enable debug info
Date: Fri, 15 Jul 2022 19:55:17 +0000
Message-ID: <181530.c1185862009@nixpkgs.nixlore.dev>
In-Reply-To: <181530@nixpkgs.nixlore.dev>
References: <181530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181530#issuecomment-1185862009
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Hmm, a downside to this change is that RUST_BACKTRACE doesn't work any more.  I wonder if we can do anything about that, like maybe not strip the backtrace info somehow?~

<ins>Turns out this didn't work before either.</ins>
