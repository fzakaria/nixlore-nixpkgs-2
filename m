From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Wed, 04 May 2022 14:43:54 +0000
Message-ID: <137232.c1117409139@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1117409139
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, didn't notice, maybe you can try using brave from my branch [here](https://github.com/jaen/nixpkgs/commit/2722ca8a56fd0068ff443edde6ee0cfd766af671) and see if it solves the issue? If it doesn't then I guess we can explicitly add `libGL` instead, like @alexjp suggests
