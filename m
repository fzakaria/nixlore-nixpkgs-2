From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 20:51:11 +0000
Message-ID: <186963.c1219949015@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219949015
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation, that's very interesting!

My conf is here https://github.com/PaulGrandperrin/nix-systems/blob/main/flake.nix (systemd in the initrd is not commited)
Sorry, it's a little bit of a mess right now...

Can you give me some pointer about how to get a shell at the end of stage1 / beginning of stage2? and anything that can help me debug this ?

Now that I understand things better, I think I'll be able to investigate much better!
