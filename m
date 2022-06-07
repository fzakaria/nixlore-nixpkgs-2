From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] calamares installer: quality of life improvements
Date: Tue, 07 Jun 2022 23:40:17 +0000
Message-ID: <176475.c1149277923@nixpkgs.nixlore.dev>
In-Reply-To: <176475@nixpkgs.nixlore.dev>
References: <176475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176475#issuecomment-1149277923
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that in the mentioned video  the firefox package is still part of `environment.systemPackages` instead of in `user.users.foo.packages`. We also added thunderbird. 

We made that change in https://github.com/NixOS/nixpkgs/commit/6051f8028dd0487d73a657b524e4247934d34350
