From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: rely on upstream for default governor
Date: Sat, 03 Jul 2021 19:49:16 +0000
Message-ID: <129084.c873461151@nixpkgs.nixlore.dev>
In-Reply-To: <129084@nixpkgs.nixlore.dev>
References: <129084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129084#issuecomment-873461151
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand, if it is `null` why are you automatically going for `performance`. The kernel configuration basically tells what should happen by default, `If in doubt, use the default setting.`

If frequency scaling were to be disabled, isn't that what the `userspace` governor is for.
