From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelldap: 1.4.0 -> 1.5.1
Date: Fri, 29 Sep 2023 16:40:43 +0000
Message-ID: <257777.c1741192678@nixpkgs.nixlore.dev>
In-Reply-To: <257777@nixpkgs.nixlore.dev>
References: <257777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257777#issuecomment-1741192678
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka oh thanks for your review. I found out what wen't wrong. When I initially changed the upstream repo, I forgot to bump the version. I noticed that und changed the version in the derivation. The build was successful, as the unchanged source hash was still cached and it actually build an old version.

I updated the hash now and had to update the dependencies too. It should work now.
