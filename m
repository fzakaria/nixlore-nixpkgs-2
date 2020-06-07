From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 07 Jun 2020 15:33:34 +0000
Message-ID: <89388.c640236518@nixpkgs.nixlore.dev>
In-Reply-To: <89388@nixpkgs.nixlore.dev>
References: <89388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89388#issuecomment-640236518
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so https://savannah.gnu.org/support/?109050 and `autoreconfHook` weren't enough, because until https://git.savannah.gnu.org/cgit/autogen.git/commit/?h=5cbe233387d7f7b36752736338d1cd4f71287daa there were scripts producing autoconf :scream: in our version, and one of those `PKG_CONFIG` from the patch was evaluated too early. I'll make a manual patch until we bump the versions.
