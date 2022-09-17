From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Sat, 17 Sep 2022 17:00:08 +0000
Message-ID: <191129.c1250105620@nixpkgs.nixlore.dev>
In-Reply-To: <191129@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#issuecomment-1250105620
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Winter (2022-09-15 04:37:09)
> @pacien I took care of the `matrix-sdk-crypto-nodejs` changes we
> discussed -- let me know what you think.

The changes look good to me.

> Still not sure about `napi-rs-cli`, though...

I would simply just go with the path that Yarn (or `mkYarnPackage`)
would have used to install the `.js` files.
