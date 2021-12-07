From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram: modprobe: ERROR: could not insert 'zram': Invalid argument
Date: Tue, 07 Dec 2021 04:32:56 +0000
Message-ID: <146383.c987560129@nixpkgs.nixlore.dev>
In-Reply-To: <146383@nixpkgs.nixlore.dev>
References: <146383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146383#issuecomment-987560129
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got this same issue and before rebooting i tested changing the path order in kmod expr and it worked https://github.com/NixOS/nixpkgs/pull/149244
