From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-barcode: 0.13.1 -> 0.14.0
Date: Sat, 21 May 2022 17:04:21 +0000
Message-ID: <173443.c1133670058@nixpkgs.nixlore.dev>
In-Reply-To: <173443@nixpkgs.nixlore.dev>
References: <173443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173443#issuecomment-1133670058
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should get rid of the argument `imagesSupport` and instead specify
```
passthru.extras-require = {
  images = [ pillow ];
};
```
See https://nixos.org/manual/nixpkgs/unstable/#idm140737316522976.
