From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota: unexpected error
Date: Thu, 20 Apr 2023 13:05:24 +0000
Message-ID: <221379.c1516294295@nixpkgs.nixlore.dev>
In-Reply-To: <221379@nixpkgs.nixlore.dev>
References: <221379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221379#issuecomment-1516294295
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I still can't reproduce this issue. I'm just thinking out loud trying to troubleshoot what is going on, but what if you run this? The idea is to see why you get that self-register error:
```
export LD_DEBUG=libs
nix build github:WolfangAukang/nixpkgs/tutanota-fix#tutanota-desktop
./result/bin/tutanota-desktop
```
