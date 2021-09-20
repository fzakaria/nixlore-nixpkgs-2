From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imagemagick is missing ghostscript dependency: sh: gs: command not found
Date: Mon, 20 Sep 2021 12:19:56 +0000
Message-ID: <138638.c922877790@nixpkgs.nixlore.dev>
In-Reply-To: <138638@nixpkgs.nixlore.dev>
References: <138638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138638#issuecomment-922877790
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (is this intentional ...?)

i guess it is

```
$ du -sh ...
7.5M    /nix/store/5y9h17zys1acvl7km33v3mxmqdppf0km-imagemagick-7.1.0-4

42M     /nix/store/kx6anz5ns96zwjyk3hc8860lpz68p9gn-ghostscript-9.53.3
16M     /nix/store/qv9gicyklp3dp3l48d24fp8vn9vi69r0-ghostscript-9.53.3-doc
```

closing
