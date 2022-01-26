From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: fix path to opensc-pkcs11 shared lib
Date: Wed, 26 Jan 2022 19:06:48 +0000
Message-ID: <156889.c1022504751@nixpkgs.nixlore.dev>
In-Reply-To: <156889@nixpkgs.nixlore.dev>
References: <156889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156889#issuecomment-1022504751
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right! I'll go with the latter and make the additional make flag conditional on `withPkcs11`
