From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/separate-debug-info.sh: don't inhibit strip hook
Date: Sun, 07 Aug 2022 20:09:07 +0000
Message-ID: <185537.c1207476719@nixpkgs.nixlore.dev>
In-Reply-To: <185537@nixpkgs.nixlore.dev>
References: <185537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185537#issuecomment-1207476719
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry let me expand on that - specifically https://github.com/NixOS/nixpkgs/pull/164520/files#r846774388.

It would be really good to handle `.a` files, because otherwise adding `separateDebugInfo` has the danger of being a bomb that leaves unstripped `.a` files in the regular output, massively bloating it.
