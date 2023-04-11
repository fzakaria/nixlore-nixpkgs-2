From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: repair for darwin
Date: Tue, 11 Apr 2023 17:28:57 +0000
Message-ID: <225646.c1503814008@nixpkgs.nixlore.dev>
In-Reply-To: <225646@nixpkgs.nixlore.dev>
References: <225646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225646#issuecomment-1503814008
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue seems to be specific to [nixpkgs](https://github.com/NixOS/nixpkgs/blob/a6c2a73e14546acabab93605bbbccaaacf2523a3/pkgs/development/compilers/gcc/common/pre-configure.nix#L52-L82)

I'm not sure I fully understand the comment from the linked code, but is there, from nixpkgs point of view, a "correct way" to detect `aligned_alloc` availability that we could try and merge upstream?  Maybe @Calvin-L, the author of the comment, knows

I think it's OK to merge this patch for now though, as soon as we see that it fixes the build
