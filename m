From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam_mount: fix unmounting and add module config options
Date: Tue, 05 Apr 2022 08:03:46 +0000
Message-ID: <167215.c1088393492@nixpkgs.nixlore.dev>
In-Reply-To: <167215@nixpkgs.nixlore.dev>
References: <167215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167215#issuecomment-1088393492
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have built a wrapper-script around `lsof` which works as a kind of fake-ofl and it also works nicely. This makes `hxtools` for `pam_mount` obsolete again.
