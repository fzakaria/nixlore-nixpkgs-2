From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 15:47:22 +0000
Message-ID: <119281.c818841648@nixpkgs.nixlore.dev>
In-Reply-To: <119281@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#issuecomment-818841648
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think theres still some impurity, perhaps hard-coded paths in the executable? running it on NixOS gives me:
> `./results/lbry/bin/lbry: line 4: /nix/store/vlcdkjbgm8v6k0w2v39f88y0r2vk8i4w-lbry-desktop-0.50.2/lib/lbry-desktop/lbry: No such file or directory`

Odd, can you try `ls result/lib/lbry-desktop/`?  (I'll test it on my own NixOS machine as well)
