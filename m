From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-parser: 1.0.4 -> 1.0.5
Date: Sat, 26 Aug 2023 14:38:55 +0000
Message-ID: <251573.r1596906876@nixpkgs.nixlore.dev>
In-Reply-To: <251573@nixpkgs.nixlore.dev>
References: <251573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251573#pullrequestreview-1596906876
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nix changes LGTM and the binary seems to work (although this is the first time I have used `url-parser`).

I also had a look at the code changes and they look fine. One thing to note is that this is a breaking change since `1.0.4`: the expected order of the arguments has changed which can be seen in the [README changes](https://github.com/thegeeklab/url-parser/commit/3875ad7a2cae4bfacc721e1d9a85bf4e3ba5abba#diff-b335630551682c19a781afebcf4d07bf978fb1f8ac04c6bf87428ed5106870f5).

Reviewed-by: michaelgrahamevans <michaelgrahamevans@users.noreply.github.com>
