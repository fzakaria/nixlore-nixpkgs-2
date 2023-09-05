From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.05] Backport fixes for davinci-resolve
Date: Tue, 05 Sep 2023 02:48:16 +0000
Message-ID: <253230.c1705873739@nixpkgs.nixlore.dev>
In-Reply-To: <253230@nixpkgs.nixlore.dev>
References: <253230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253230#issuecomment-1705873739
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python2 has been dead for 3 years, bit late to the game now...

Anyway, I disagree that this qualifies for the security exemption in the backport process. It really depends on the threat model, but in general, I do not believe the mere existence of python2 in the store is substantial enough to outweigh the breakage involved when DVR changes major versions (which is substantial and much more realistic).

If you want the latest, that's what unstable is for.
