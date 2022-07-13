From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2111 -> 2203
Date: Wed, 13 Jul 2022 03:12:48 +0000
Message-ID: <167563.c1182715472@nixpkgs.nixlore.dev>
In-Reply-To: <167563@nixpkgs.nixlore.dev>
References: <167563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167563#issuecomment-1182715472
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version causes VMWare to crash whenever the settings menu is accessed on a running (Windows) client. It seems that none of the settings work when toggled. For example, "image scaling" is always enabled. Assuming this isn't only on my end, this should be rolled back

I am able to recreate this crash behavior. Somehow I have managed to avoid running into that myself until now.
It seems to crash for me if I just click the "Connection" toolbar menu a few times.
I am looking into why this happens.
2203 is affected. 2111 is not.
