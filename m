From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deploying nixos-unstable from 9a6aabc4 -> 937a9d1e breaks GLIBC on activation, requiring reboot
Date: Tue, 02 May 2023 10:21:06 +0000
Message-ID: <228899.c1531228506@nixpkgs.nixlore.dev>
In-Reply-To: <228899@nixpkgs.nixlore.dev>
References: <228899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228899#issuecomment-1531228506
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat So let's change that and make it so that selecting an alternative allocator does not result in instability, data loss or service failure. It's possible to test these things. If I get the time, I will be fixing this, but it's not high on my personal priority list right now.
