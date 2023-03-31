From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Respect global config.cudaSupport
Date: Fri, 31 Mar 2023 17:35:28 +0000
Message-ID: <224068.c1492342705@nixpkgs.nixlore.dev>
In-Reply-To: <224068@nixpkgs.nixlore.dev>
References: <224068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224068#issuecomment-1492342705
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe let's save that for a future PR? Is there not a situation in which someone might want cudaSupport but not mklSupport?

Then they'd explicitly set `config.mklSupport = false`.
I got to thinking in this direction, because MKL is another source of outPath deviations that we have. NixOS-QCHem and such do override it IIRC. I just build both flavours
