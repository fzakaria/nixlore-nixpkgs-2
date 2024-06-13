From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade service doesn't start
Date: Thu, 13 Jun 2024 06:43:11 +0000
Message-ID: <245522.c2164648115@nixpkgs.nixlore.dev>
In-Reply-To: <245522@nixpkgs.nixlore.dev>
References: <245522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245522#issuecomment-2164648115
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is here some documentation or how to? I wasn't able to find any for update service topic.

https://nixos.org/manual/nixos/unstable/options#opt-system.autoUpgrade.flags says:
```
If you are using flakes and use a local repo you can add [ "--update-input" "nixpkgs" "--commit-lock-file" ] to update nixpkgs.
```
added `Jul 9, 2020` https://github.com/NixOS/nixpkgs/commit/c9daa81eff922d9f77d136cfcff0ea05d40024e0#diff-295546cedcf2ba0ea2e8f3370394e7307205c746f3b982f6056f688560447ecaR59
