From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka (GraalVM) have broken UTF-8 support
Date: Wed, 15 Nov 2023 09:42:28 +0000
Message-ID: <260161.c1812114205@nixpkgs.nixlore.dev>
In-Reply-To: <260161@nixpkgs.nixlore.dev>
References: <260161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260161#issuecomment-1812114205
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also hit this today. I tested the same version(v1.3.186) from upstream binary release, which does not have this issue. https://github.com/babashka/babashka/releases/download/v1.3.186/babashka-1.3.186-linux-amd64-static.tar.gz

Shall we always sync the same version of graavm as upstream build ci? https://github.com/babashka/babashka/pull/1640
