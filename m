From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-init.service: error while merging configuration due to api key reset
Date: Tue, 10 Oct 2023 22:49:23 +0000
Message-ID: <260262.c1756388585@nixpkgs.nixlore.dev>
In-Reply-To: <260262@nixpkgs.nixlore.dev>
References: <260262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260262#issuecomment-1756388585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm indeed we recently changed a few details in the `syncthing-init.service` script in:

- https://github.com/NixOS/nixpkgs/pull/259259 

I tried to write a nixos test to test some of these issues, and I experienced numerous other bugs, and I sort of reproduced the issue as well. I Reverted

- #259259

In:

- https://github.com/NixOS/nixpkgs/pull/260303

And reopened:

- https://github.com/NixOS/nixpkgs/issues/259256

cc @Lassulus .
