From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Mon, 21 Aug 2023 07:51:30 +0000
Message-ID: <250398.c1685828564@nixpkgs.nixlore.dev>
In-Reply-To: <250398@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#issuecomment-1685828564
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pip being the bottom of ~all python packages means I can't really fully test this locally. (even though it "looks" innocuous). I'm unfamiliar with how PR's of this kind might need special handling.

Not anymore. With the changes on staging pip isn't a python bootstrapping package anymore. It is however still used by some packages at times.
