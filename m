From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lv2 + sratom + lilv: support cross-compilation
Date: Tue, 12 Apr 2022 15:57:50 +0000
Message-ID: <151811.c1096910241@nixpkgs.nixlore.dev>
In-Reply-To: <151811@nixpkgs.nixlore.dev>
References: <151811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151811#issuecomment-1096910241
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, thought about that already and I think it'd be a good idea. It'd require some documentation updates and testing of the packages that do require it (they exist). Depending on how many packages need it it may even be more logical to put them in the derivations itself.

It's also unfortunate that the flags introduce qemu to all packages that use it, which can cause a native rebuild of qemu before the package actually builds.
