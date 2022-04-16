From: "SebastienWae" <SebastienWae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-sta fails to build
Date: Sat, 16 Apr 2022 07:38:47 +0000
Message-ID: <166035.c1100596236@nixpkgs.nixlore.dev>
In-Reply-To: <166035@nixpkgs.nixlore.dev>
References: <166035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166035#issuecomment-1100596236
X-GitHub-Login: SebastienWae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea when this issue will be resolved via the patch? I just failed to compile broadcom_sta when attempting to upgrade to kernel 5.17.1 on a Macbook Pro late 2013.

It's unlikely to happen anytime soon, since it looks like no one with merging permission has hardware that uses this driver.

Maybe if @teto has some time he could review it since he is already familiar with it, and it seems that the PR is just the patch used by Arch.

In the meantime you can try and [review](https://nixos.org/manual/nixpkgs/stable/#chap-reviewing-contributions) the [PR](https://github.com/NixOS/nixpkgs/pull/166232) made bye X9VoiD.
