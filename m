From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission service fails to start inside a container
Date: Mon, 13 Nov 2023 21:52:30 +0000
Message-ID: <258793.c1809187546@nixpkgs.nixlore.dev>
In-Reply-To: <258793@nixpkgs.nixlore.dev>
References: <258793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258793#issuecomment-1809187546
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh, indeed, adding only `/run/systemd` was one the alternatives suggested in https://github.com/NixOS/nixpkgs/pull/103043#issue-738076411 , so we can try your suggestion.

@eyJhb, IMHO disabling `PrivateMounts=` or `PrivateUsers=` should not be the default, we could make them use `mkDefault` though, would that be enough for you?
