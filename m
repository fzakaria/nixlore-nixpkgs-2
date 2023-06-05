From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: 20221102.1 -> 20230529.0
Date: Mon, 05 Jun 2023 02:29:48 +0000
Message-ID: <235852.c1575949042@nixpkgs.nixlore.dev>
In-Reply-To: <235852@nixpkgs.nixlore.dev>
References: <235852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235852#issuecomment-1575949042
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build does seem to work in practice for me but the nixos test fails for reasons I don't understand yet... Removing the `runsc do` line does make it pass on my bare metal machine, but mysteriously fails under WSL2...
