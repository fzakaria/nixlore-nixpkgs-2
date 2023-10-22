From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grc: add support for absolute store paths
Date: Sun, 22 Oct 2023 21:41:04 +0000
Message-ID: <256581.c1774206614@nixpkgs.nixlore.dev>
In-Reply-To: <256581@nixpkgs.nixlore.dev>
References: <256581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256581#issuecomment-1774206614
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`grc $(chase $(whence ps)) aux`
and
`grc ps aux`
have colors

Would be nice to upstream
