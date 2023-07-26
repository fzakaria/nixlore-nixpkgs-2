From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add a patch to fix emacs easypg
Date: Wed, 26 Jul 2023 08:10:21 +0000
Message-ID: <245479.c1651193544@nixpkgs.nixlore.dev>
In-Reply-To: <245479@nixpkgs.nixlore.dev>
References: <245479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245479#issuecomment-1651193544
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs only workaround:

```elisp
(fset 'epg-wait-for-status 'ignore)
```

If this only affects Emacs, should we not patch Emacs itself, rather than patching this security tool for everybody else?
