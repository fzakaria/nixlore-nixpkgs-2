From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsm-client: use `libxcrypt-legacy`, drop `openssl_1_1`, use `concatLines` in module
Date: Mon, 10 Apr 2023 16:39:02 +0000
Message-ID: <224859.c1502038543@nixpkgs.nixlore.dev>
In-Reply-To: <224859@nixpkgs.nixlore.dev>
References: <224859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224859#issuecomment-1502038543
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I wouldn't vouch for the security of the libraries bundled with this, but I've already said that it's proprietary, so that's probably a given.

I wouldn't either, but there are likely many more libraries bundled with `tsm-client`, and IBM regularly publishes updates with security fixes in one of those libraries (e.g. there have been a couple of updates due to `log4j`).  We just have to hope/assume that IBM patches vulnerabilities in all bundled libraries (hopefully even in OpenSSL 1.0) in a timely manner.

It would be good to have this merged before the NixOS 23.05 branch-off to have a working `tsm-client` in the next stable release.
