From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_14: is EOL on 2023-04-30, nodejs_16: goes EOL during 23.05 release
Date: Sat, 13 May 2023 10:15:05 +0000
Message-ID: <229910.c1546614437@nixpkgs.nixlore.dev>
In-Reply-To: <229910@nixpkgs.nixlore.dev>
References: <229910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229910#issuecomment-1546614437
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently taking a look at wiki.js (because there are apparently no plans for v2 to fix nodejs 18 support and in fact there's a runtime error that can be trivially reproduced with the VM test in nixpkgs). Since I doubt that v3 will come up soonish, I'll try to fix this on my own.
