From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-forgit: add completions
Date: Thu, 06 Jul 2023 12:50:06 +0000
Message-ID: <241873.c1623624941@nixpkgs.nixlore.dev>
In-Reply-To: <241873@nixpkgs.nixlore.dev>
References: <241873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241873#issuecomment-1623624941
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. Is `$out/share/zsh/site-functions` in `fpath` on your system?

I have `~/.zsh/plugins/zsh-forgit` in `fpath`, but not the path to `site-functions`.

However, that doesn't seem to help:

```
❯ fpath+="~/.zsh/plugins/zsh-forgit/share/zsh/site-functions"
❯ source ~/.zsh/plugins/zsh-forgit/share/zsh/zsh-forgit/git-forgit.zsh
_git-forgit: command not found
```

(but `~/.zsh/plugins/zsh-forgit/share/zsh/site-functions/_git-forgit` was installed okay).
