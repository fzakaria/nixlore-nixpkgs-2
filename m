From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix editorconfig action
Date: Tue, 28 Feb 2023 19:05:02 +0000
Message-ID: <218853.c1448709693@nixpkgs.nixlore.dev>
In-Reply-To: <218853@nixpkgs.nixlore.dev>
References: <218853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218853#issuecomment-1448709693
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

Just chiming here... we also had issue with that action lately (see https://github.com/fossar/nix-phps/pull/211)

Idea: How about switching to [`prettier`](https://prettier.io/) instead of the Github Action (example: https://github.com/loophp/collection/blob/master/.github/workflows/prettier.yml) WDYT ?
