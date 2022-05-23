From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us killed by SIGILL
Date: Mon, 23 May 2022 17:09:49 +0000
Message-ID: <174147.c1134931553@nixpkgs.nixlore.dev>
In-Reply-To: <174147@nixpkgs.nixlore.dev>
References: <174147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174147#issuecomment-1134931553
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stepped through commits that touched zoom-us. The behavior appears to start with bb17d93a56ae3bc47255c6f2136f56afee87d231(no launch), resp. with 215155b44065e6b2652535f720fa04ac20e8980f (SIGILL observed).
