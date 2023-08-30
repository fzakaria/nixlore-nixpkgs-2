From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 30 Aug 2023 23:04:43 +0000
Message-ID: <224848.c1699966156@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1699966156
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again! Sorry I'm slow to respond, but it'd be great to see your PR merged!

> Seems like it's now working again without LD_LIBRARY_PATH. This time it can't find libcuda.so.1

Hmm, what was the last time you rebased the branch on master? There was an issue about the broken `autoAddOpenglRunpathHook` a week or two ago
