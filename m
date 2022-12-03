From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: add /home to pathsNeededForBoot
Date: Sat, 03 Dec 2022 13:04:39 +0000
Message-ID: <203768.c1336156851@nixpkgs.nixlore.dev>
In-Reply-To: <203768@nixpkgs.nixlore.dev>
References: <203768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203768#issuecomment-1336156851
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in https://github.com/NixOS/nixpkgs/pull/146142#issuecomment-974735181 @mightyiam says

> adding a path to the defaults of neededForBoot also means its inclusion in the initrd image, I suppose. Now, in NixOS, by default there's only a single link there, but some user might have placed more files there. Upgrading and not knowing of this change could result in a larger initrd for that user.
