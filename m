From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darknet: init at 2022-05-05
Date: Mon, 05 Sep 2022 13:19:48 +0000
Message-ID: <170794.c1237016626@nixpkgs.nixlore.dev>
In-Reply-To: <170794@nixpkgs.nixlore.dev>
References: <170794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170794#issuecomment-1237016626
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unable to build
> 
> ```
> error: Function called without required argument "cudnn" at /home/onny/.cache/nixpkgs-review/pr-170794/nixpkgs/pkgs/misc/darknet/default.nix:6, did you mean "cjdns", "cudd" or "udns"?
> ```

Solved, now you can override the cudaPackages
