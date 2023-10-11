From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-init.service: error while merging configuration due to api key reset
Date: Wed, 11 Oct 2023 20:33:11 +0000
Message-ID: <260262.c1758491516@nixpkgs.nixlore.dev>
In-Reply-To: <260262@nixpkgs.nixlore.dev>
References: <260262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260262#issuecomment-1758491516
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also found that to add several different devices you need to have different id's, so I tested with four devices with different id's.

I also found out that during my testings in https://github.com/NixOS/nixpkgs/pull/260306 .

> With my patch, all 4 devices were added to config.xml correctly and syncthing-init.service ran correctly and without errors

You are invited to submit that patch, with better formatting. I am also looking into finding a way to add dummy, but valid devices ID, for testings.
