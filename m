From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanning with utsushi results in SIGPIPE after upgrade to 22.05
Date: Mon, 11 Jul 2022 16:29:46 +0000
Message-ID: <177572.c1180620680@nixpkgs.nixlore.dev>
In-Reply-To: <177572@nixpkgs.nixlore.dev>
References: <177572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177572#issuecomment-1180620680
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I had amassed quite a backlog of documents to scan, I started a nix shell with the utsushi version I used previously, using the following command:
```
nix-shell -p utsushi -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/b0249fdf998d782e1058b0cf3239091e59e393ef.tar.gz
```
This works.

However, this is only a workaround, as this means that I need to use the `utsushi` interface for scanning, which is somewhat cumbersome to use and this also pulls in a lot of old packages via the dependencies.

I'd be happy to try out anything at this point.
