From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam-runtime: 0.20210317.0 -> 0.20210527.0
Date: Tue, 08 Jun 2021 02:25:36 +0000
Message-ID: <126138.c856388577@nixpkgs.nixlore.dev>
In-Reply-To: <126138@nixpkgs.nixlore.dev>
References: <126138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126138#issuecomment-856388577
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this fixed the pipewire issue
```
$ ls $(nix-build -A steamPackages.steam-runtime)/lib/{i386,x86_64}-linux-gnu/lib* | wc -l
98
$ ls $(nix-build -A steamPackages.steam-runtime)/lib/{i386,x86_64}-linux-gnu/lib* | grep pipe | wc -l
0
```
