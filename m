From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases.nix: convert or remove aliases older than 2019-06-01
Date: Wed, 02 Mar 2022 17:06:09 +0000
Message-ID: <161146.c1057164668@nixpkgs.nixlore.dev>
In-Reply-To: <161146@nixpkgs.nixlore.dev>
References: <161146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161146#issuecomment-1057164668
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch fyi you said in your commit message
> I replaced the packages with the ones the error messages mentioned, I
have not checked whether they are actually a no-op replacement.

they're no-op because they're the same packages you were already using


@sternenseemann
> I think at the very least aliases should show a warning when used, just like renamed module options.

this would be good and probably should have been implemented when the alias system was added

@teto 
https://github.com/NixOS/nixpkgs/pull/162511
