From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPackages.nct6687d: init at unstable-2023-09-22
Date: Sat, 21 Oct 2023 17:55:46 +0000
Message-ID: <258397.c1773878134@nixpkgs.nixlore.dev>
In-Reply-To: <258397@nixpkgs.nixlore.dev>
References: <258397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258397#issuecomment-1773878134
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor yeah me too. See https://github.com/Fred78290/nct6687d/issues/52

Could you test whether it works on that machine? Just build the package for your kernelPackages and then `sudo insmod result/lib/modules/*/updates/nct6687.ko.xz`. It'll just magically show up in `sensors`.
