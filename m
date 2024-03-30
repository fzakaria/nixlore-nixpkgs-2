From: "osmano807" <osmano807@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: daisyui
Date: Sat, 30 Mar 2024 13:26:48 +0000
Message-ID: <247043.c2028055212@nixpkgs.nixlore.dev>
In-Reply-To: <247043@nixpkgs.nixlore.dev>
References: <247043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247043#issuecomment-2028055212
X-GitHub-Login: osmano807
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@larstvei Try my pull request

As explained in the pull request, don't know the feasibility of this package in the nixpkgs repo, maybe we should put all npm or web development packages in another repo.
For example, I'm maintaining private packages of [prettier-plugin-jinja-template](https://github.com/davidodenwald/prettier-plugin-jinja-template) and [prettier-plugin-tailwindcss](https://github.com/tailwindlabs/prettier-plugin-tailwindcss), with a patched prettier package to add the `node_modules` to it similar to the nixpkgs tailwindcss definition.
Nevertheless, I can't make VSCode [tailwindcss-intellisense](https://github.com/tailwindlabs/tailwindcss-intellisense) work as it needs a project `node_modules`, and I'm not too inclined to hack a nix derivation to add all those packages node_modules right now.

This web world have a serious dependency management problem...
