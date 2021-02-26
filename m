From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Fri, 26 Feb 2021 17:25:35 +0000
Message-ID: <114482.c786783722@nixpkgs.nixlore.dev>
In-Reply-To: <114482@nixpkgs.nixlore.dev>
References: <114482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482#issuecomment-786783722
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I have no idea how to implement such a test (or any tests) here. Can you point me at the right part of the manual(s) offhand? I guess the best way would be to actually generate the json files as an extra build step and place them in a nix-support output. Then the test could grab any files that are there and diff them against the ones in the module.

@collares that's A LOT of patches for something with bi-weekly releases. At that point I'd rather just grab the latest git revision...
