From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 9.5.3 -> 9.5.4
Date: Wed, 13 Apr 2022 10:16:01 +0000
Message-ID: <168442.c1097867057@nixpkgs.nixlore.dev>
In-Reply-To: <168442@nixpkgs.nixlore.dev>
References: <168442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168442#issuecomment-1097867057
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on NixOS and ran `/nix/store/yyl3f74lshq3dl54z18ap81l3n3i248p-cypress-9.5.4/bin/Cypress --version` which resulted in
```
[154984:0413/121004.508300:ERROR:gpu_init.cc(453)] Passthrough is not supported, GL is swiftshader, ANGLE is 
9.5.4
```

I suspect the passthrough error is due to my system setup (Nvidia GPU with unfree drivers), but I may be mistaken.
Running the binary without any flags seems to work fine as well.
