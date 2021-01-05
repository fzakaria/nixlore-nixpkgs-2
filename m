From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyarlo: init at 0.2.4
Date: Tue, 05 Jan 2021 18:28:55 +0000
Message-ID: <108236.c754816922@nixpkgs.nixlore.dev>
In-Reply-To: <108236@nixpkgs.nixlore.dev>
References: <108236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108236#issuecomment-754816922
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108236` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.pyarlo

  2 packages built:

- python37Packages.pyarlo
- python38Packages.pyarlo

Fails on Python 3.9 because `python39Packages.fixtures` is marked as broken.
