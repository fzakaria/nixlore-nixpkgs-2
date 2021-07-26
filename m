From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: conservative undefined variables
Date: Mon, 26 Jul 2021 08:43:04 +0000
Message-ID: <130607.c886502759@nixpkgs.nixlore.dev>
In-Reply-To: <130607@nixpkgs.nixlore.dev>
References: <130607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130607#issuecomment-886502759
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it would be nicer if `*Phases` were (pre-declared as) arrays, but that would be a larger change and perhaps considered incompatible.  (Almost no place in NixPkgs seems to use them as arrays now.)
