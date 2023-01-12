From: "roman" <roman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Thu, 12 Jan 2023 23:41:32 +0000
Message-ID: <210256.c1381110366@nixpkgs.nixlore.dev>
In-Reply-To: <210256@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#issuecomment-1381110366
X-GitHub-Login: roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest you to create a Github repository for it before package it, instead of creating such an internalized package.

Great idea. I created a [personal repository](https://github.com/roman/locate-dominating-file) for this project. 

I replicated the `default.nix` that repository has in `nixpkgs`, is the same content (different `src` attribute, though). 

Do you know if there is an elegant way to use that file instead? I'm guessing not, as the only way I see to make it work is that we do an `import from derivation`, and that probably is a _nono_.
