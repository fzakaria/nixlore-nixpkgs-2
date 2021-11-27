From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] toShell*: turn nix data-structures into its shell equivalents
Date: Sat, 27 Nov 2021 08:51:42 +0000
Message-ID: <147551.c980526722@nixpkgs.nixlore.dev>
In-Reply-To: <147551@nixpkgs.nixlore.dev>
References: <147551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147551#issuecomment-980526722
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For big maps, `passAsFile` already exists and can be used with `toShellMap`. For people who object to using `eval`, they should equally object to generating a file and using `source`, since that’s just a less efficient reimplementation of `eval`. Neither seems like a good reason to double the surface area of this library interface, to me. But I’m happy to hear what other reviewers think.
