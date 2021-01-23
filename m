From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitwig 3.2.7 does not start
Date: Sat, 23 Jan 2021 20:57:45 +0000
Message-ID: <110516.c766177900@nixpkgs.nixlore.dev>
In-Reply-To: <110516@nixpkgs.nixlore.dev>
References: <110516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110516#issuecomment-766177900
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out to be an issue unrelated to this package.

For reference, I had messed something up in my config that set the permission of `/etc/machine-id` to 600, which causes Bitwig (and other apps, like Steam), to crash on startup. It so happens that in the case of Bitwig, it doesn't report anything.
