From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] connman: 1.38 -> 1.39
Date: Sat, 13 Feb 2021 12:57:18 +0000
Message-ID: <112931.c778615511@nixpkgs.nixlore.dev>
In-Reply-To: <112931@nixpkgs.nixlore.dev>
References: <112931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112931#issuecomment-778615511
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reverse dependencies like `connman-gtk` don't need to be updated, do they?

I don't think so because the take the `connman` derivation as input, so they will be rebuilt with the correct version.
