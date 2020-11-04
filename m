From: "EuAndreh" <EuAndreh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Wed, 04 Nov 2020 21:20:22 +0000
Message-ID: <102668.c721981280@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#issuecomment-721981280
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `mdpo` is also accessible as a top-level package:

```shell
nix-shell -I nixpkgs=. -p mdpo --run 'md2po --help'
```
