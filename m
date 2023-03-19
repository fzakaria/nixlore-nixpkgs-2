From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make it easier to integrate external derivations in nixpkgs
Date: Sun, 19 Mar 2023 10:13:03 +0000
Message-ID: <217679.c1475189990@nixpkgs.nixlore.dev>
In-Reply-To: <217679@nixpkgs.nixlore.dev>
References: <217679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217679#issuecomment-1475189990
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the functionality to synchronize files from upstream to nixpkgs, indeed, there isn't much difference with `overrideAttrs`. I can't think of a better approach, but I still think the current situation is not ideal. IMO, there isn't a good way to share nix expressions between nixpkgs and upstream projects.
