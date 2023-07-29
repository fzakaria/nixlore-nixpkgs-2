From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo2-cli: fix zsh completion
Date: Sat, 29 Jul 2023 23:50:29 +0000
Message-ID: <246113.c1656966696@nixpkgs.nixlore.dev>
In-Reply-To: <246113@nixpkgs.nixlore.dev>
References: <246113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246113#issuecomment-1656966696
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
installShellCompletion: warning: assuming path `target/aarch64-unknown-linux-gnu/release/_solo2' is zsh; please specify with --zsh
```

hmm, maybe worthwhile using a separate installShellCompletion command?
