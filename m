From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: add wayland to enable hardware accelerated video decode
Date: Tue, 01 Jun 2021 21:04:35 +0000
Message-ID: <125244.c852443959@nixpkgs.nixlore.dev>
In-Reply-To: <125244@nixpkgs.nixlore.dev>
References: <125244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125244#issuecomment-852443959
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and I had a problem with it running on native wayland (about the same modifications to the package) on a hd7850 with radeon drivers. The stream quality has way worse at the same bitrate, even when using software decoding.
I needed to run it with `-platform xcb` to have the same quality, so I guess the problem was with qt and my drivers, and that cannot be fixed in this PR.
I do not have this computer on hand right now, so I can't provide more infos.
