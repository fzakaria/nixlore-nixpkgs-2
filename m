From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: add missing tools
Date: Sun, 31 May 2020 18:46:13 +0000
Message-ID: <89195.c636511687@nixpkgs.nixlore.dev>
In-Reply-To: <89195@nixpkgs.nixlore.dev>
References: <89195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89195#issuecomment-636511687
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Hmm, that's strange. It is working for me, and I haven't been able to reproduce. It also seems to be working on the OfBorg builder: https://github.com/NixOS/nixpkgs/pull/89195/checks?check_run_id=722214621

What filesystem are you using? I've tried this on two different machines, using `zfs` and `btrfs`. Could you think of any other impurities that might affect this?
