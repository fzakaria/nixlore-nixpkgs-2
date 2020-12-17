From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsa: init at unstable-2020-12-16
Date: Thu, 17 Dec 2020 11:02:55 +0000
Message-ID: <91203.c747370254@nixpkgs.nixlore.dev>
In-Reply-To: <91203@nixpkgs.nixlore.dev>
References: <91203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91203#issuecomment-747370254
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>the problem is that `export NIX_PATH=nixpkgs=/path/to/my/clone/nixpkgs` is not well taken into account during the `nixos-rebuild` step

you have to use `nixos-rebuild switch -I nixpkgs=/path/to/my/clone/nixpkgs`

thanks for testing and updating! i will check it out later. then you can review it again and we might find someone to merge. i think the issue was that no one had hardware to review...
