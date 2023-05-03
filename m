From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Wed, 03 May 2023 03:45:21 +0000
Message-ID: <229475.c1532423071@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1532423071
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a start, I have categorized the packages around the ones I use.
I know it will be hard to update the list, but please check it out.

Repackage candidate (has package-lock.json)
- @google/clasp
- @tailwindcss/language-server
- @tailwindcss/line-clamp
- @tailwindcss/typography
- create-react-app
- dockerfile-language-server-nodejs
- markdownlint-cli
- npm
- pyright
- tailwindcss
- textlint
- textlint-rule-diacritics
- textlint-rule-stop-words
- textlint-rule-terminology
- wrangler

Repackaged
- @bitwarden/cli #218923

Can't be repackaged
#### `No package-lock.json`
##### with `yarn`
- bash-language-server
- markdown-preview-nvim
- prettier
- textlint-plugin-latex
- textlint-rule-abbr-within-parentheses
- textlint-plugin-latex
- textlint-rule-en-max-word-count
- textlint-rule-max-comma
- textlint-rule-no-start-duplicated-conjunction
- textlint-rule-period-in-list-item
- textlint-rule-unexpanded-acronym
- textlint-rule-write-good
- yarn

##### with `pnpm`
- conventional-changelog-cli
- cspell
- grammarly-languageserver
- pnpm
- vercel

##### with `npm` but no package-lock.json
- @tailwindcss/aspect-ratio
- @tailwindcss/forms
- eslint
- markdownlint-cli2
- textlint-rule-common-misspellings
