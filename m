From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iotop: CONFIG_TASK_DELAY_ACCT not enabled in kernel
Date: Thu, 17 Mar 2022 16:21:08 +0000
Message-ID: <160361.c1071042135@nixpkgs.nixlore.dev>
In-Reply-To: <160361@nixpkgs.nixlore.dev>
References: <160361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160361#issuecomment-1071042135
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with [this](https://repo.or.cz/iotop.git/commit/a14256a3ff74eeee59493ac088561f1bafab85a7) commit. Still has this issue.
![iotop-newest](https://user-images.githubusercontent.com/75130626/158845968-06a7b013-aeca-425c-ba9a-5db1d065e699.png)

Setting `kernel.task_delayacct` to 1 works for me.
