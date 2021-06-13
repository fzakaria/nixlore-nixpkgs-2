From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Sun, 13 Jun 2021 17:10:37 +0000
Message-ID: <126611.c860242716@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-860242716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather avoid creating different variants of derivations if we can split them in non-overlapping fashion. Something like https://github.com/NixOS/nixpkgs/commit/460a9dff0200a49cc5d777ee41b93372e307fa44, though that could use some cleanup as well.
