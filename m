From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin doesn't support separateDebugInfo (a fact which is also undocumented)
Date: Tue, 30 Jul 2024 23:56:45 +0000
Message-ID: <203380.c2259386593@nixpkgs.nixlore.dev>
In-Reply-To: <203380@nixpkgs.nixlore.dev>
References: <203380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203380#issuecomment-2259386593
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien agreed that this should only be done when compiling in debug mode, but when that is the case, then getting those (heavy) debug symbols is the whole point.
