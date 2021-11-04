From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correctly joining `LD_LIBRARY_PATH` and similar bash variables throughout nixpkgs
Date: Thu, 04 Nov 2021 18:27:54 +0000
Message-ID: <144646.c961307873@nixpkgs.nixlore.dev>
In-Reply-To: <144646@nixpkgs.nixlore.dev>
References: <144646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144646#issuecomment-961307873
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO stdenv's addToSearchPath (when available) is the most correct way to do this.

For non-package use cases (like NixOS modules, e.g. `systemd.services` definitions), that counts as "not available", right? Or could it still be used there?
