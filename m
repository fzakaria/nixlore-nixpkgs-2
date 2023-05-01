From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server packaging issues
Date: Mon, 01 May 2023 18:52:45 +0000
Message-ID: <229337.c1530070273@nixpkgs.nixlore.dev>
In-Reply-To: <229337@nixpkgs.nixlore.dev>
References: <229337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229337#issuecomment-1530070273
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just use

```nix
    (python3.withPackages (p: (with p; [
      python-lsp-server
      python-lsp-ruff
    ])))
```

and it just works so I'm not aware the problem. Is that a problem when multiple plugins are used?
