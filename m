From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ocaml print intf
Date: Sun, 15 Aug 2021 06:42:13 +0000
Message-ID: <134110.c899004388@nixpkgs.nixlore.dev>
In-Reply-To: <134110@nixpkgs.nixlore.dev>
References: <134110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134110#issuecomment-899004388
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixpkgs-review pr 134110` fails with: 

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/134110

1 package marked as broken and skipped:
ocamlPackages.ocaml-print-intf
```

But the shell it drops me into builds the package correctly with `nix-build . -A ocamlPackages.ocaml-print-intf`. Can someone help me understand what `nixpkgs-review` does exactly? Is it applicable to this PR?
