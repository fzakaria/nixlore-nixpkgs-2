From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.debugpy
Date: Thu, 16 Mar 2023 01:10:07 +0000
Message-ID: <221359.c1471121739@nixpkgs.nixlore.dev>
In-Reply-To: <221359@nixpkgs.nixlore.dev>
References: <221359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221359#issuecomment-1471121739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tracked it down to the [etils 0.9.0 -> 1.0.0 update](https://github.com/NixOS/nixpkgs/pull/218614/commits/a029159e51322101647bb56fb6c53227235fdc13)

debugpy doesn't depend on etils
