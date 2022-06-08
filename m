From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigner: fix for gradle_5
Date: Wed, 08 Jun 2022 07:43:19 +0000
Message-ID: <176853.c1149575521@nixpkgs.nixlore.dev>
In-Reply-To: <176853@nixpkgs.nixlore.dev>
References: <176853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176853#issuecomment-1149575521
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I tested this with our project that's stuck with Gradle 5 due to React Native dependency issues and it builds!
```
 > $(nix-build --no-out-link -A pkgs.apksigner)/bin/apksigner version                    
0.9
```
Thanks @linsui!
