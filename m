From: "lammermann" <lammermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuhi: init at 0.5
Date: Tue, 04 Jan 2022 13:02:11 +0000
Message-ID: <153353.c1004790863@nixpkgs.nixlore.dev>
In-Reply-To: <153353@nixpkgs.nixlore.dev>
References: <153353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153353#issuecomment-1004790863
X-GitHub-Login: lammermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen that some checks failed but I don't no what to do to fix that (My knowledge of nix is still very limited).

My current guess is, that some problem with the `pkgconfig` argument prevents the `makeOverridable` function from working correctly. But I have no clue what to change.

Any advice about what I could do to fix the problems would be very much appreciated.
