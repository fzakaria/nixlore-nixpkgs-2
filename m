From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psudohash: init at unstable-2023-05-15
Date: Wed, 26 Jul 2023 01:01:20 +0000
Message-ID: <245421.c1650809021@nixpkgs.nixlore.dev>
In-Reply-To: <245421@nixpkgs.nixlore.dev>
References: <245421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245421#issuecomment-1650809021
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a simple python script with no external dependencies, we can just use `stdenv.mkDerivation` and `patchShebangs`and call it a day.
