From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has issues with performace on btrfs filesystem.
Date: Sun, 11 Apr 2021 10:18:00 +0000
Message-ID: <119100.c817283414@nixpkgs.nixlore.dev>
In-Reply-To: <119100@nixpkgs.nixlore.dev>
References: <119100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119100#issuecomment-817283414
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My entire drive was formatted with btrfs, so yes the home directory was also btrfs.
My drive is rotating(HDD). 
Kernel Version is :- 
`Linux X542URR 5.11.11 #1-NixOS SMP Tue Mar 30 12:30:31 UTC 2021 x86_64 GNU/Linux`
There was an issue which made btrfs slower in 5.10 I think but this issue was experienced even in the lts(5.4 at the time) and 5.11.
