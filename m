From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Fri, 26 Nov 2021 05:07:18 +0000
Message-ID: <138741.r816420850@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#pullrequestreview-816420850
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is missing `mkRenamedOptionModule` for renamed options.

Or `mkRemovedOptionModule` if the options are not equivalent I guess.
