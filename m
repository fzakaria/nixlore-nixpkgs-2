From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/testing: factor out VM functionality
Date: Tue, 19 Sep 2023 06:25:03 +0000
Message-ID: <139788.c1724897881@nixpkgs.nixlore.dev>
In-Reply-To: <139788@nixpkgs.nixlore.dev>
References: <139788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139788#issuecomment-1724897881
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a framework for physical hardware is very laborious to set up (i have maintained labs with test HW myself) seems very specific (everyone would have sufficiently different HW so that the software setup is significantly different), that i would even consider using a completely different implementation of the test framework (especially because you can't run such a setup in the nix sandbox) more useful than somehow fiddling all this complexity into this one, resulting in niche-usage anyway. I'd prefer not to mix such immense complexity into this relatively simple tool.

As a good backend we could choose any other hypervisor or container solution. Really anything that could be useful to many.
