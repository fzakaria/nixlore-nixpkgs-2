From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Sat, 07 Oct 2023 11:08:34 +0000
Message-ID: <258863.c1751683529@nixpkgs.nixlore.dev>
In-Reply-To: <258863@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#issuecomment-1751683529
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still does not build on `aarch64-darwin`. Keep in mind that CP2K is limited to `x86_64-linux` here also.
Maybe it's best to limit all new packages to `linux`? If someone wants to use them on darwin, they can turn it back on and test it properly.
