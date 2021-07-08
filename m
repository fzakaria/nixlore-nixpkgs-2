From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixUnstable: 2.4pre20210601_5985b8b -> 2.4pre20210707_02dd6bb
Date: Thu, 08 Jul 2021 10:18:10 +0000
Message-ID: <129574.c876317725@nixpkgs.nixlore.dev>
In-Reply-To: <129574@nixpkgs.nixlore.dev>
References: <129574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129574#issuecomment-876317725
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: this issue seems to only occur when having multiple stores (e.g. on multiple machines for remote-building). A workaround for the issue is `nix --option builders ''`. I'd personally prefer to still wait until it's clear what's causing this, but if others prefer to merge this now to get the GC fix into master, I'm fine with it as well.
