From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Make msize larger to silence warning
Date: Sat, 20 Nov 2021 14:17:49 +0000
Message-ID: <142577.c974656563@nixpkgs.nixlore.dev>
In-Reply-To: <142577@nixpkgs.nixlore.dev>
References: <142577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-974656563
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, a bigger `msize` consumes more memory, so if it was contraindicated before, that's probably the cause. Increasing `memorySize` should solve that.
