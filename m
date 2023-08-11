From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtwebkit: mktemp: failed to create file via template 'striperr.XXXXXX': No such file or directory
Date: Fri, 11 Aug 2023 18:55:03 +0000
Message-ID: <248569.c1675227206@nixpkgs.nixlore.dev>
In-Reply-To: <248569@nixpkgs.nixlore.dev>
References: <248569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248569#issuecomment-1675227206
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'll need a similar fix like the ones in https://github.com/NixOS/nixpkgs/commit/3af97fc9ee54f7e5fff7fea4043dfd533c13cfed
Wasn't caught in staging because it's marked insecure
