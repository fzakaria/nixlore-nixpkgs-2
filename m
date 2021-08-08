From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Sun, 08 Aug 2021 21:30:23 +0000
Message-ID: <125979.c894858402@nixpkgs.nixlore.dev>
In-Reply-To: <125979@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#issuecomment-894858402
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change kind of decreases the usability of `nixos-build-vms` IMHO:

* `nixos-run-vms` is the *primary* use-case for `nixos-build-vms` IMHO, so I don't want to see it gone!
* `nixos-test-driver` should default to `--interactive` in that case because the test-script of a VM network crreated by `nixos-build-vms` is empty.

EDIT: does this make sense? I'd file a patch tomorrow.
