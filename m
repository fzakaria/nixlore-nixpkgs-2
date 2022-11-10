From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 10 Nov 2022 22:56:12 +0000
Message-ID: <155851.c1311002408@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1311002408
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also thinking about something like this in `all-packages.nix`

```
  lispImplementations = callPackage ../development/lisp-modules-new {};
  inherit (lispImplementations) abcl ccl clisp clasp ecl sbcl;
```

let me know of any thoughts
