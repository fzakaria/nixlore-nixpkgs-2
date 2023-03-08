From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystone: make sure dylib's install name is correct on darwin
Date: Wed, 08 Mar 2023 17:24:58 +0000
Message-ID: <217201.c1460537269@nixpkgs.nixlore.dev>
In-Reply-To: <217201@nixpkgs.nixlore.dev>
References: <217201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217201#issuecomment-1460537269
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note: I'm baffled that we only see this issue for heystone. It gets libkeystone via a `pkgconfig-depends` entry in the Cabal file. I assume most other C binding Haskell libs do the same. Is there something wrong with how libkeystone is packaged, or might this Darwin issue also occur elsewhere...?
