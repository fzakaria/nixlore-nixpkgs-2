From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: switch from 14.x to 16.x to keep up with the lts release
Date: Tue, 26 Oct 2021 03:17:44 +0000
Message-ID: <142915.c951521334@nixpkgs.nixlore.dev>
In-Reply-To: <142915@nixpkgs.nixlore.dev>
References: <142915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142915#issuecomment-951521334
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam you might be interested by this.
I think this is a good idea, however, many packages using the default nodejs might break with this.
Not sure what is the best way to do this. Wait for the 21.11 release then merge ?
Should we try to contact individual nodejs packages maintainers ?
I think the main problem here will be node-packages, If I'm not wrong, node2nix will break with node 16.
