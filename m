From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3: don't patch out -Wl,-stack_size,1000000"
Date: Thu, 31 Mar 2022 18:54:18 +0000
Message-ID: <166516.c1084985224@nixpkgs.nixlore.dev>
In-Reply-To: <166516@nixpkgs.nixlore.dev>
References: <166516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166516#issuecomment-1084985224
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alrighty, after doing some more investigation, I now think that reverting this commit is the wrong approach, and that a patch to `kitty` in `nixpkgs` is the right call until things are addressed upstream. I've tried to start that conversation on the upstream repo here: https://github.com/kovidgoyal/kitty/issues/289#issuecomment-1084982042
