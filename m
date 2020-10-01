From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Thu, 01 Oct 2020 18:15:51 +0000
Message-ID: <99016.c702311746@nixpkgs.nixlore.dev>
In-Reply-To: <99016@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#issuecomment-702311746
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following error when trying to build this:
```
unpacking source archive /nix/store/yfxwlbc1r7k62y4k1v5hc5g9vd6xdlbz-wrap-ansi-5.1.0.tgz
unpacking source archive /nix/store/c5mrzczb3k2j5n8387wiqn12lqvz8w1j-yargs-14.2.3.tgz
unpacking source archive /nix/store/llms5dwk7sv6fcfcm1hjwg1n56md09p9-yargs-parser-15.0.1.tgz
unpacking source archive /nix/store/ldjjxy75frr4acjywaggs00mpdpqzvc2-yauzl-2.10.0.tgz
unpacking source archive /nix/store/lbb37yhx0sdqzp6aswllfw37y7m3llp4-yeast-0.1.2.tgz
cp: cannot stat '/nix/store/dmy4bwy0as5xl4l0zh424viypi8viz0a-photoprism/package.json': No such file or directory
error: --- Error --- nix-daemon
builder for '/nix/store/mzwzf5ivgp5larzmbhrv3y6pvpgn5yn3-node-dependencies-photoprism-1.0.0.drv' failed with exit code 1; last 10 log lines:
```
