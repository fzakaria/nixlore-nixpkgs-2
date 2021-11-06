From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos rebuild fails with "No space left on device"
Date: Sat, 06 Nov 2021 08:59:16 +0000
Message-ID: <141417.c962421250@nixpkgs.nixlore.dev>
In-Reply-To: <141417@nixpkgs.nixlore.dev>
References: <141417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141417#issuecomment-962421250
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem with nixos and btrfs too. I have ~70GB free space and nixos-rebuild sometimes says nos space left. I solved it couple of times by deleting some unneeded stuff that added ~1GB of free space, and after that everything worked fine. So there might be something wrong with btrfs...
