From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghcjs.ghcWithPackages` fails with "error: value is a path while a set was expected" for certain packages
Date: Tue, 08 Feb 2022 12:06:49 +0000
Message-ID: <158600.c1032536705@nixpkgs.nixlore.dev>
In-Reply-To: <158600@nixpkgs.nixlore.dev>
References: <158600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158600#issuecomment-1032536705
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't sure which packages were bundled, so I tried 16 packages (one by one) from one of my projects. Here are the results:

- Produces error: 
  - `reflex`
  - `reflex-dom`
  - `warp`
  - `wai-extra`
  - `wai-app-static`
  - `http-reverse-proxy`
  - `aeson`
- Does **not** produce error: 
  - `wai`
  - `text`
  - `containers`
  - `resourcet`
  - `blaze-builder`
  - `blaze-html`
  - `http-client`
  - `bytestring`
  - `case-insensitive`
