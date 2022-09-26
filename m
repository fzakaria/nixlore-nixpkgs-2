From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Mon, 26 Sep 2022 15:10:14 +0000
Message-ID: <103997.c1258186428@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1258186428
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetch* are just fetchers not package creators so the things that use them for that should be converted to use mkDerivation
