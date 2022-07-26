From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: update stackage and hackage
Date: Tue, 26 Jul 2022 11:36:41 +0000
Message-ID: <182400.c1195368895@nixpkgs.nixlore.dev>
In-Reply-To: <182400@nixpkgs.nixlore.dev>
References: <182400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182400#issuecomment-1195368895
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robx Thanks for your diagnosis, I've addressed the problem in ff7abeabe9c2b8e9ef0d47d8ef8cafc64b6d609f – we can just downgrade `hasql-dynamic-statements` until we switch Stackage version (hasql 1.6 will never make it into LTS 19 sadly).
