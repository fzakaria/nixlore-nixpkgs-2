From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Change self to finalAttrs
Date: Sat, 22 Apr 2023 16:04:27 +0000
Message-ID: <227459.c1518693184@nixpkgs.nixlore.dev>
In-Reply-To: <227459@nixpkgs.nixlore.dev>
References: <227459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227459#issuecomment-1518693184
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The times I came across this particular issue were here:

- https://github.com/NixOS/nixpkgs/pull/212600#discussion_r1086946120
- https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103897193

There are others but I don't remember perfectly.

About the ripgrep command, this is not the typical searching for this:

```
➜ rg -l 'mkDerivation *\( *finalAttrs' | wc -l      
298
➜ rg -l 'mkDerivation *\( *self' | wc -l      
42
```
