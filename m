From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: crashes when trying to open a file selection dialog
Date: Wed, 24 Jun 2020 23:29:51 +0000
Message-ID: <90645.c649126686@nixpkgs.nixlore.dev>
In-Reply-To: <90645@nixpkgs.nixlore.dev>
References: <90645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90645#issuecomment-649126686
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Sorry again, I incorrectly assumed that hydra cache was out of date. Looking into it further I found that it only works inside my Emacs environment created with `buildEnv`. Outside my Emacs environment it fails, even with the latest version. It seems like the lutris derivation is not explicitly including a required dependency.
