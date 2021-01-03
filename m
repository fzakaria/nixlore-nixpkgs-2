From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-DetectSpellLang: init at 2020-01-13
Date: Sun, 03 Jan 2021 14:06:26 +0000
Message-ID: <107026.c753622551@nixpkgs.nixlore.dev>
In-Reply-To: <107026@nixpkgs.nixlore.dev>
References: <107026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107026#issuecomment-753622551
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm actually the patch was a bad idea it generates an error:
```
Erreur détectée en traitant function detectspelllang#detectspelllang :
ligne   23 :
E15: Expression invalide : g:detectspelllang_langs./nix/store/l9rzczak0chmxc92p6fwg243ks6p3024-aspell-0.60.8/bin/aspell
```

because of https://github.com/Konfekt/vim-DetectSpellLang/blob/master/autoload/detectspelllang.vim#L24

so g:detectspelllang_program should stay "aspell".

Let's not patch the plugin at all and sorry for the wrong review.
