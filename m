From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice: usb redirection fails with setcap
Date: Wed, 27 Jul 2022 18:05:47 +0000
Message-ID: <183123.c1197116845@nixpkgs.nixlore.dev>
In-Reply-To: <183123@nixpkgs.nixlore.dev>
References: <183123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183123#issuecomment-1197116845
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, false alarm. I didn't notice that I already added setcap `cap_fowner+ep` in my config, which wasn't on Nixpkgs at the time I wanted to use this. Therefore they collide and bite me in the neck later on.
