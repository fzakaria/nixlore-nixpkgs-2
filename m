From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.cryptography*: pin at 2.9.2
Date: Sat, 08 Aug 2020 05:59:47 +0000
Message-ID: <94852.c670829550@nixpkgs.nixlore.dev>
In-Reply-To: <94852@nixpkgs.nixlore.dev>
References: <94852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94852#issuecomment-670829550
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that is pyca/cryptography#5335. It's really annoying! Upstream did suggest how to handle it, by setting a certain value in case of pytest. https://github.com/pyca/cryptography/pull/5346. I think the best approach is to patch it out.
