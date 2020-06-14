From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set SOURCE_DATE_EPOCH to a value python supports
Date: Sun, 14 Jun 2020 09:04:03 +0000
Message-ID: <89794.c643739131@nixpkgs.nixlore.dev>
In-Reply-To: <89794@nixpkgs.nixlore.dev>
References: <89794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89794#issuecomment-643739131
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just because you use `nix-shell`, which gives an environment corresponding to a *build* environment. Using it for different purposes is not what it is meant for. Yes, its a convenient tool to use, we do it all the time, but you should be aware of its limitations.
