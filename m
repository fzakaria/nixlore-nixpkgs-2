From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] buildDotnetModule: `--output` derpecated for building solutions
Date: Tue, 14 Mar 2023 11:01:37 +0000
Message-ID: <221002.c1467882279@nixpkgs.nixlore.dev>
In-Reply-To: <221002@nixpkgs.nixlore.dev>
References: <221002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221002#issuecomment-1467882279
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I've noticed that. Original build failure was caused by another bug which I've mistaken for this warning (see more on that in the linked issue). Do you think it is feasible to follow the advice from the docs to run action without `--output` and copy binaries separately?
