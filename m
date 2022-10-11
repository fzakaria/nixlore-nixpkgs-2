From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: refactor platform restriction
Date: Tue, 11 Oct 2022 13:12:22 +0000
Message-ID: <194621.c1274666819@nixpkgs.nixlore.dev>
In-Reply-To: <194621@nixpkgs.nixlore.dev>
References: <194621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194621#issuecomment-1274666819
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it make more sense to disable the mouse if headless?

I'm not sure if I understand what your proposing. Is there another implied change, in addition to changing the logic for the mouse configuration?

Currently, the module enables the mouse when not headless: [[see lines 66-81](https://github.com/NixOS/nixpkgs/blob/5b1af4a24015387e0013ec4539d976e2b6b4ee9a/nixos/modules/virtualisation/vmware-guest.nix#L66-L81)]
