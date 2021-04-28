From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update emacs2nix and update-melpa.el
Date: Wed, 28 Apr 2021 22:48:05 +0000
Message-ID: <120354.c828830609@nixpkgs.nixlore.dev>
In-Reply-To: <120354@nixpkgs.nixlore.dev>
References: <120354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120354#issuecomment-828830609
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, the issue this PR fixes affects the following Emacs packages:
```
fennel-mode
geiser
geiser-chez
geiser-chibi
geiser-chicken
geiser-gambit
geiser-guile
geiser-mit
geiser-racket
gif-screencast
ligo-mode
mixed-pitch
modus-themes
oer-reveal
org-re-reveal
python-mode
recomplete
spell-fu
undo-fu
undo-fu-session
xref-rst
zotero
```

Once this is merged, re-running the 'update-melpa' script and merging a PR with the updated 'recipes-archive-melpa.json' will make these packages accessible again.
