From: "kelszo" <kelszo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth low energy devices stopped working on newer linux kernels (6.4)
Date: Thu, 27 Jul 2023 16:27:08 +0000
Message-ID: <242313.c1653955955@nixpkgs.nixlore.dev>
In-Reply-To: <242313@nixpkgs.nixlore.dev>
References: <242313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242313#issuecomment-1653955955
X-GitHub-Login: kelszo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly not. I couldn't find any good error logs/messages and couldn't find anything relevant on the kernels bugzilla. What I can say is that this problem was replicated on two different devices (HP Elitebook and Dell Precision) both running NixOS on the latest kernel, downgrading to 6.1 helped on both.

Also other bluetooth devices worked, seems to be isolated to just LE devices. So most likely some bug in Bluez kernel modules for LE?

Did downgrading help you?
