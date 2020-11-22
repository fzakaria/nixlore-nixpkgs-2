From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 3.7.12 -> 4.0
Date: Sun, 22 Nov 2020 03:07:53 +0000
Message-ID: <104425.c731687461@nixpkgs.nixlore.dev>
In-Reply-To: <104425@nixpkgs.nixlore.dev>
References: <104425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104425#issuecomment-731687461
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems like `dwarfdump` is actually a different executable on Mac (https://stackoverflow.com/questions/30078012/dwarfdump-differences-between-osx-and-linux-and-how-to-avoid-them), so I just added a patch to force objdump on darwin.
