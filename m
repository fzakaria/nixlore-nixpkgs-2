From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Tue, 10 Aug 2021 13:49:19 +0000
Message-ID: <91084.c896044643@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-896044643
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `ociTools` seems like it isn't really solving the same problem. It seems to build quite a minimal single layer image. It also seems to be the older format and not schemaVersion 2.

Yeah, that could well be. Like I say, we overhauled dockerTools, but it was only just after ociTools was added IIRC.
