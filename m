From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Tue, 02 Feb 2021 14:14:18 +0000
Message-ID: <111551.c771663078@nixpkgs.nixlore.dev>
In-Reply-To: <111551@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#issuecomment-771663078
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I think the documentation is clear enough now, that `amdgpu-pro` is most likely not what you want, unless you have very special needs.
It may be a good idea to remove it entirely (either from the docs or even the whole driver from nixpkgs), but I think this is better left for another pr. Otherwise I fear this will sit around unmerged forever.
