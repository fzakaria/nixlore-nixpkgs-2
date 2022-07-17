From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: add `number`
Date: Sun, 17 Jul 2022 16:54:55 +0000
Message-ID: <181834.c1186571742@nixpkgs.nixlore.dev>
In-Reply-To: <181834@nixpkgs.nixlore.dev>
References: <181834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181834#issuecomment-1186571742
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should probably discourage the use of floats in nixos modules due to inaccuracies like https://github.com/NixOS/nix/issues/5733. any float with enough significant digits (more than six) *will* be mutilated, and that can't be a good thing for modules
