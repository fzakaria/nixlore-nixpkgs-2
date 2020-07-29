From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangMultiStdenv is unable to link i686 code
Date: Wed, 29 Jul 2020 05:04:04 +0000
Message-ID: <94023.c665432663@nixpkgs.nixlore.dev>
In-Reply-To: <94023@nixpkgs.nixlore.dev>
References: <94023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94023#issuecomment-665432663
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been running a git bisect since yesterday, still need to do the final build but it seems like it's homing in on 704daf7a6e4e5f26c5b0ad67ed8bd1b2090aa8ed being the breaking commit.
