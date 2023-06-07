From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-02
Date: Wed, 07 Jun 2023 05:58:21 +0000
Message-ID: <235556.c1579951680@nixpkgs.nixlore.dev>
In-Reply-To: <235556@nixpkgs.nixlore.dev>
References: <235556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235556#issuecomment-1579951680
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where should I be reporting build failures? It seems that the following are broken:
```
/nix/store/dmqqm6x6g1nj58cw5sl63qkdhjmisspw-glew-x86_64-unknown-linux-gnu-1.10.0.drv
/nix/store/r4pnyfmy1qf0lnqk7k54rdnwfrz7sf4q-SDL_ttf-x86_64-unknown-linux-gnu-2.0.11.drv
/nix/store/m0wz8dn1145l8cgds2fl78z5ymqsq9bi-libIDL-x86_64-unknown-linux-gnu-0.8.14.drv
/nix/store/qc5mjr2i0lmzd6rbl0sk85gfkrx59x2q-libgdiplus-x86_64-unknown-linux-gnu-6.0.5.drv
/nix/store/sz7a6fi9lbvnrhczs5m5x39vh9f7mchf-timidity-x86_64-unknown-linux-gnu-2.15.0.drv
/nix/store/nkjs8jjdf4iw42immjq23sz1bdf21yyf-rustfmt-nightly-x86_64-unknown-linux-gnu-1.69.0.drv
```
I would also like to see if the above derivations (exact same hashes) also fail on Hydra.
