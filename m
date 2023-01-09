From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Mon, 09 Jan 2023 08:24:49 +0000
Message-ID: <200225.c1375257681@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#issuecomment-1375257681
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how we would test that, as the fact that today the QEMU VM can't access the global network is a consequence of the sandboxing, not the QEMU configuration. Maybe be trying to access the VM from outside the VM, but I think it would mean either not using the test infrastructure, or doing some changes to it.
