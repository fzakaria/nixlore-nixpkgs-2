From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: fix subjectAltName in test snakeoil certs
Date: Fri, 28 Aug 2020 11:39:40 +0000
Message-ID: <96149.c682478488@nixpkgs.nixlore.dev>
In-Reply-To: <96149@nixpkgs.nixlore.dev>
References: <96149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96149#issuecomment-682478488
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is anyone else able to reproduce this? Or @flokli are you able to investigate?

I had the same thing happen when working on #91121, and I can't narrow down what I did to fix it.. 

You could try adding `acme.wait_for_unit("network.target")` before the curl commands?
