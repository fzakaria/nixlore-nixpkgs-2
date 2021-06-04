From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.13.1 -> 0.14.0
Date: Fri, 04 Jun 2021 15:30:43 +0000
Message-ID: <125655.c854816635@nixpkgs.nixlore.dev>
In-Reply-To: <125655@nixpkgs.nixlore.dev>
References: <125655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125655#issuecomment-854816635
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk If you are not busy, could I request your help on this? If you feel the issue is not detailed enough or if you don't have time, no worries.

From a quick look it seems at the output that you posted, it seems that the include directory of nghttp2 is not not added to cflags (per `-I`). You could try adding `libnghttp2` to `checkInputs`.
