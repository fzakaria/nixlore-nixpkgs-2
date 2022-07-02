From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra_unstable: 2022-06-16 -> 2022-06-30
Date: Sat, 02 Jul 2022 08:12:44 +0000
Message-ID: <179722.c1172858786@nixpkgs.nixlore.dev>
In-Reply-To: <179722@nixpkgs.nixlore.dev>
References: <179722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179722#issuecomment-1172858786
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stressed my laptop out, still cannot reproduce the timeouts in tests, I believe the default time out of 60 seconds should be long enough. I do reproduce the timeout in hydra-init, and let's see if ofborg is happy with this patch only.
