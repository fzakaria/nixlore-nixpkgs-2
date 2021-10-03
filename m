From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sv2v: 0.0.8 -> 0.0.9
Date: Sun, 03 Oct 2021 09:17:44 +0000
Message-ID: <140339.c932895413@nixpkgs.nixlore.dev>
In-Reply-To: <140339@nixpkgs.nixlore.dev>
References: <140339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140339#issuecomment-932895413
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hackage-packages.nix` is generated automatically, so your change would be rolled back likely. Since 0.0.9 is on hackage, it'll land in `haskellPackages` automatically the next time we fetch updates from Hackage. In that sense, there's nothing for you to do other than wait for it to happen :)
