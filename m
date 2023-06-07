From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity - No usable version of libssl was found
Date: Wed, 07 Jun 2023 00:48:48 +0000
Message-ID: <205019.c1579666345@nixpkgs.nixlore.dev>
In-Reply-To: <205019@nixpkgs.nixlore.dev>
References: <205019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205019#issuecomment-1579666345
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the same issue with unityhub 3.4.2 on nixos-23.05. From searching the issue online people seem to find that downloading the downgraded version of libssl (1.1) made it start to work, which should be the package openssl_1_1 (a insecure package). I tried to install openssl_1_1 but it seems the editor (2021.3.26f1) still could not find it.

I also tried with unity editor 2019, but it wouldn't even start to create a project (I don't think it is related to this issue, but didn't let me test if 2019 was affect anyway).
