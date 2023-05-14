From: "ChrisPattison" <ChrisPattison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.retworkx: remove
Date: Sun, 14 May 2023 22:54:56 +0000
Message-ID: <225812.c1547019903@nixpkgs.nixlore.dev>
In-Reply-To: <225812@nixpkgs.nixlore.dev>
References: <225812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225812#issuecomment-1547019903
X-GitHub-Login: ChrisPattison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add an entry to python-aliases.nix

Sorry, I forgot this package is part of the public interface. Probably this alias should be made to throw an exception after the freeze, because the rustworkx has deprecated the retworkx name
