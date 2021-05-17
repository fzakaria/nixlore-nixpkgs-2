From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime conflict for libpng in ROOT 6.22.08
Date: Mon, 17 May 2021 20:47:03 +0000
Message-ID: <123408.c842627409@nixpkgs.nixlore.dev>
In-Reply-To: <123408@nixpkgs.nixlore.dev>
References: <123408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123408#issuecomment-842627409
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you reproduce the crash with
```bash
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/83d907fd760d9ee4f49b4b7e4b1c6682f137b573.tar.gz -p root --pure --run "root"
```
?
