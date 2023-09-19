From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factorio: unable to run the campaign
Date: Tue, 19 Sep 2023 17:08:53 +0000
Message-ID: <91409.c1726106107@nixpkgs.nixlore.dev>
In-Reply-To: <91409@nixpkgs.nixlore.dev>
References: <91409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91409#issuecomment-1726106107
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe [`LD_PRELOAD`](https://github.com/NixOS/nixpkgs/pull/73165#issuecomment-623125078) the file copy function to restore the writable flag for each file/directory, copied from `/nix/store`...
