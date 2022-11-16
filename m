From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix cross-compilation
Date: Wed, 16 Nov 2022 22:02:14 +0000
Message-ID: <201093.c1317729168@nixpkgs.nixlore.dev>
In-Reply-To: <201093@nixpkgs.nixlore.dev>
References: <201093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201093#issuecomment-1317729168
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by non-vendored heimdal? Upstream heimdal packaged in nixpkgs is not compatible with samba. Samba requires its [own fork](https://gitlab.com/samba-team/devel/lorikeet-heimdal).
