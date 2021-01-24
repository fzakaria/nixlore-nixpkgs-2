From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Sun, 24 Jan 2021 23:53:07 +0000
Message-ID: <110201.c766462955@nixpkgs.nixlore.dev>
In-Reply-To: <110201@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#issuecomment-766462955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GitHub with a bas32 checksum that you told me I cannot generate outside of nixOS

That is not correct. You can use nix which you can use on any other Linux distribution.

> with mutliple iterations of ofborg more ahead

Please do not use ofborg to generate checksums. It is not meant for this.

@nthorne could you maintain this package? If not we should think about removing it completely.
