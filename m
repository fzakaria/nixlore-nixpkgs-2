From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] curl: backport security patches from 7.83.0
Date: Sat, 30 Apr 2022 05:11:20 +0000
Message-ID: <170659.r958443944@nixpkgs.nixlore.dev>
In-Reply-To: <170659@nixpkgs.nixlore.dev>
References: <170659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170659#pullrequestreview-958443944
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux, x86_64-darwin, aarch64-darwin

```
nix-build -A curl
./result-bin/bin/curl https://www.icanhazip.com
unlink ./result-bin
nix-build -A curlFull
./result-bin/bin/curl https://www.icanhazip.com
```

Let me know if there's a better way to test these things, I'm keen to learn more.

Reviewed-by: lovek323 <lovek323@users.noreply.github.com>
