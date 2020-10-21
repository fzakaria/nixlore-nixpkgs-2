From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix qemu_test being used in normal VMs
Date: Wed, 21 Oct 2020 14:04:29 +0000
Message-ID: <101246.r513724181@nixpkgs.nixlore.dev>
In-Reply-To: <101246@nixpkgs.nixlore.dev>
References: <101246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101246#pullrequestreview-513724181
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just wrote a very similar patch before I found this.

We should probably add a `virtualisation.qemu.package = pkgs.qemu_test;` line to `nixos/modules/testing/test-instrumentation.nix` to ensure the tests are still using that.

Otherwise it looks fine. I haven't executed this code yet tho..
