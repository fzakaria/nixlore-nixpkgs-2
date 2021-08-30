From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typer: 0.3.2 -> 0.4.0
Date: Mon, 30 Aug 2021 16:44:04 +0000
Message-ID: <136159.c908501751@nixpkgs.nixlore.dev>
In-Reply-To: <136159@nixpkgs.nixlore.dev>
References: <136159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136159#issuecomment-908501751
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks `markdown-anki-decks`
```
builder for '/nix/store/0ak8p8d201w2k4ikib0wnp324712z4a4-markdown-anki-decks-1.0.0.drv' failed with exit code 1; last 10 log lines:
  Removed build tracker: '/build/pip-req-tracker-57kxxp3r'
  Finished creating a wheel...
  Finished executing pipBuildPhase
  installing
  Executing pipInstallPhase
  /build/markdown-anki-decks-1.0.0/dist /build/markdown-anki-decks-1.0.0
  Processing ./markdown_anki_decks-1.0.0-py3-none-any.whl
  Requirement already satisfied: python-frontmatter<2.0.0,>=1.0.0 in /nix/store/a4ah5a9r9z58y77rzd41aclqfdfqqg8v-python3.9-python-frontmatter-1.0.0/lib/python3.9/site-packages (from markdown-anki-decks==1.0.0) (1.0.0)
  ERROR: Could not find a version that satisfies the requirement typer<0.4.0,>=0.3.2 (from markdown-anki-decks) (from versions: none)
  ERROR: No matching distribution found for typer<0.4.0,>=0.3.2
```
