From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Thu, 03 Sep 2020 17:26:55 +0000
Message-ID: <97008.c686639645@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-686639645
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I haven't looked into correctness of this PR, except for [some doubts I have](https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-686443675) but those should be fixable without a significant rebuild.  EDIT: meaning... feel free to use this PR for now, if you think it's good enough (overall the situation is unpleasant for 20.09).

I'm rather thinking of a better solution; perhaps a separate libudev derivation.
