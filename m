From: "tervis-unikie" <tervis-unikie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Mon, 06 Jun 2022 06:24:25 +0000
Message-ID: <174266.c1147092812@nixpkgs.nixlore.dev>
In-Reply-To: <174266@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#issuecomment-1147092812
X-GitHub-Login: tervis-unikie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still builds both.
Only when building static, the binaries will now depend on the archive rather than the shared object.
(Earlier it tried to staticly link a shared object into binaries)
Dynamic build is still happening exactly as earlier.

Environment variable is of course doable, but in this case it seemed redundant information.
