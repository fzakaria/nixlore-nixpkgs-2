From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Sat, 17 Apr 2021 15:21:12 +0000
Message-ID: <118819.c821839509@nixpkgs.nixlore.dev>
In-Reply-To: <118819@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#issuecomment-821839509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @SuperSandro2000 for all the help. btw are your sure about the `cargoSha256` suggested change? All the tests that I did was done with the old one because the new one was failing. But apparently the CI passes

Do you already have the rust 1.51 update in your branch? That changed some cargoSha hashes. Also if you have the old hash cached on your machine it uses that one instead of recreating the archive with a different hash. Try invalidating it and see if it recreates the hash.
