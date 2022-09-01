From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_5: 5.1 -> 5.1.1
Date: Thu, 01 Sep 2022 14:04:25 +0000
Message-ID: <189170.c1234328945@nixpkgs.nixlore.dev>
In-Reply-To: <189170@nixpkgs.nixlore.dev>
References: <189170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189170#issuecomment-1234328945
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does as hydra doesn't try to build it? ofborg and nixpkgs-review don't work quite the same way so they still count it as a rebuild.
> I don't see the point in doing this as it doesn't scale, the underlying issue should be fixed.

Actually, when I used nixpkgs-review to build displaylink PR (https://github.com/NixOS/nixpkgs/pull/189259#issuecomment-1234186414), it did not list any build package.
Seems to be inheritance that is not happening.

Workaround at: https://github.com/NixOS/nixpkgs/pull/189266
