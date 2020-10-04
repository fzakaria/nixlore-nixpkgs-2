From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Sun, 04 Oct 2020 16:37:54 +0000
Message-ID: <98785.r501639345@nixpkgs.nixlore.dev>
In-Reply-To: <98785@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#pullrequestreview-501639345
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if https://github.com/paritytech/substrate ever gets a bump to master, this build will fail (cargoDeps hash will change). Please use an immutable source like a commit or tag
