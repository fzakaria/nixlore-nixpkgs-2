From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gajim: No emojis
Date: Sun, 24 Sep 2023 01:22:24 +0000
Message-ID: <222438.c1732449412@nixpkgs.nixlore.dev>
In-Reply-To: <222438@nixpkgs.nixlore.dev>
References: <222438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222438#issuecomment-1732449412
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://gitlab.com/engmark/root/-/merge_requests/381/diffs?commit_id=ccf422aa1b805d213dbe3fae63f224979b8bb1de) was both necessary and sufficient to fix missing emoji such as "🛇":

```nix
{
  fonts.fonts = [
    pkgs.noto-fonts
  ];
}
```
