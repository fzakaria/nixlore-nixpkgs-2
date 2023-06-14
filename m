From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Wed, 14 Jun 2023 20:59:38 +0000
Message-ID: <225503.c1591976494@nixpkgs.nixlore.dev>
In-Reply-To: <225503@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#issuecomment-1591976494
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for fixing all of this stuff -- i do not even know how to use nix very well, however, I noticed that these still do not have 'mktexlsr':
> 
> texlive.combined.scheme-small texlive.combined.scheme-medium texlive.combined.scheme-full


It works on my machine:
```
❯ nix shell github:xworld21/nixpkgs/texlive-binaries-from-tlpdb#texlive.combined.scheme-small
❯ which mktexlsr
/nix/store/8kjdmanhamfh92cd5m270abn568jzyqj-texlive-combined-small-2022.20221227/bin/mktexlsr
```

This PR adds `mktexlsr` to `texlive-scripts`, which is contained in every scheme.
