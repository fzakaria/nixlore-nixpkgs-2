From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: disable on i686-linux
Date: Wed, 02 Jun 2021 15:36:19 +0000
Message-ID: <125392.c853131273@nixpkgs.nixlore.dev>
In-Reply-To: <125392@nixpkgs.nixlore.dev>
References: <125392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125392#issuecomment-853131273
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   We would also like to announce that with this release we will stop
>   supporting systems using 32-bit time. This includes 32-bit Linux
>   platforms like arm6, arm7, and i386.

https://mailman.powerdns.com/pipermail/pdns-users/2021-May/027218.html

Their support for 32-bit platforms simply ended with this release. Might be prudent to reflect this quote in the commit message.
