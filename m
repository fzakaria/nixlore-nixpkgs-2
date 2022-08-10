From: "ChrisPattison" <ChrisPattison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Wed, 10 Aug 2022 13:27:54 +0000
Message-ID: <185879.c1210674259@nixpkgs.nixlore.dev>
In-Reply-To: <185879@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#issuecomment-1210674259
X-GitHub-Login: ChrisPattison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The numpy version constraint is due to the current numba release not supporting numpy 1.23 https://github.com/numba/numba/issues/8263

Nixpkgs patches numba per https://github.com/NixOS/nixpkgs/pull/181620#issuecomment-1188343028
