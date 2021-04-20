From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Tue, 20 Apr 2021 13:46:38 +0000
Message-ID: <116365.c823287726@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-823287726
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg confirms tests are passing on x86_64! Thanks for fixing the maintainers typo, @omasanori :)

@timokau I updated your Singular patch from #45439 and it's working great for x86_64 (many thanks!)<s>, but running `configure` fails on aarch64 and I don't have an aarch64 machine to look at `config.log`. If you do have five minutes to build Singular, a copy of `config.log` would be very useful :) I tried using `autoreconfHook269` instead of `autoreconfHook` but it did not help</s>. It's all working fine now!
