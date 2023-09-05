From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lxd: add preseed option
Date: Tue, 05 Sep 2023 02:34:33 +0000
Message-ID: <253283.c1705863449@nixpkgs.nixlore.dev>
In-Reply-To: <253283@nixpkgs.nixlore.dev>
References: <253283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253283#issuecomment-1705863449
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh. This is yet another test, the container test, which I’m able to run locally. 

> Test "Container is mounted with lxcfs inside" failed with error: "command `lxc restart container` failed (exit code 1)"

Let’s try again and see if that was a spurious failure. 

@ofborg test lxd
