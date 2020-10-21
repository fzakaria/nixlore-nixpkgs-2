From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix qemu_test being used in normal VMs
Date: Wed, 21 Oct 2020 14:19:58 +0000
Message-ID: <101246.c713612300@nixpkgs.nixlore.dev>
In-Reply-To: <101246@nixpkgs.nixlore.dev>
References: <101246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101246#issuecomment-713612300
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should probably add a virtualisation.qemu.package = pkgs.qemu_test; line to nixos/modules/testing/test-instrumentation.nix to ensure the tests are still using that.
> 
> Wait, isn't this exactly what I'm doing in this PR?

Yes, sorry. The line breaking on the (small) GitHub Window didn't really make that obvious. It looked more like you did just reflow some of the code but indeed you are doing exactly that. :)
