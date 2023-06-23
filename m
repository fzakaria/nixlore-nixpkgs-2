From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: node-gyp fails to build due to hardcoded Xcode SDK paths in patch
Date: Fri, 23 Jun 2023 13:53:32 +0000
Message-ID: <239371.c1604318524@nixpkgs.nixlore.dev>
In-Reply-To: <239371@nixpkgs.nixlore.dev>
References: <239371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239371#issuecomment-1604318524
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it is introducing new issues though.

Can confirm it does introduce new issues (unfortunately) where you are now impurely using your host system xcode tools (which don't always exist) instead of the nixpkgs ones

I'll see if I can root this out. Can you give me an exact derivation/command to reproduce so I don't have to make my own?
