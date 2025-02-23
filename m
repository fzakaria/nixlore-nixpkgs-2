From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Nibbler
Date: Sun, 23 Feb 2025 19:24:02 +0000
Message-ID: <233181.c2677072179@nixpkgs.nixlore.dev>
In-Reply-To: <233181@nixpkgs.nixlore.dev>
References: <233181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233181#issuecomment-2677072179
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's easy to build the application from source
```
git@github.com:rooklift/nibbler.git
cd nibbler
nix-shell -p nodejs electron
npm install electron
# run nibbler by
electron .
```
However it appears to me as not as easy to package for NixOS.
