From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl5.34.0-Net-SSLeay-1.88: perl is loading libcrypto in an unsafe way
Date: Thu, 17 Feb 2022 21:28:50 +0000
Message-ID: <160258.c1043466596@nixpkgs.nixlore.dev>
In-Reply-To: <160258@nixpkgs.nixlore.dev>
References: <160258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160258#issuecomment-1043466596
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a cherry-picked version of @bobrik’s patch in #160228 yesterday and found that it worked for me so, since it’s merged now, you should hopefully be good to go!
