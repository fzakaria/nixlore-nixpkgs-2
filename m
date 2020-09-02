From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Wed, 02 Sep 2020 06:10:11 +0000
Message-ID: <94917.c685324750@nixpkgs.nixlore.dev>
In-Reply-To: <94917@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#issuecomment-685324750
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI is still red: we have a trailing space line 55. Everything should be green once this space gets removed.

Note: you probably want to configure your editor to remove those when saving a file.

```
(add-hook 'before-save-hook 'delete-trailing-whitespace)
```

on emacs.
