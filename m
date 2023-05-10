From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Wed, 10 May 2023 13:39:29 +0000
Message-ID: <231062.c1542230558@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1542230558
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the minimal self-contained way to test this package?

I tried 

```
[nix-shell:~/.cache/nixpkgs-review/pr-231062]$ ./results/espanso/bin/.espanso-wrapped service register
```

But nothing seems to happen when I type `:espanso` anywhere.
