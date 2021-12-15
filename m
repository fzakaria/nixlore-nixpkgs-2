From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions: skip performance sensitive tests
Date: Wed, 15 Dec 2021 20:01:35 +0000
Message-ID: <150885.c995170610@nixpkgs.nixlore.dev>
In-Reply-To: <150885@nixpkgs.nixlore.dev>
References: <150885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150885#issuecomment-995170610
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
SKIP Bug #66731: file: extensive backtracking [tests/cve-2014-3538-mb.phpt] reason: performance sensitive test
SKIP Bug #66731: file: extensive backtracking, with pcre.jit=0 [tests/cve-2014-3538-nojit.phpt] reason: performance sensitive test
SKIP Bug #66731: file: extensive backtracking [tests/cve-2014-3538.phpt] reason: performance sensitive test
```

Cool, this actually skips affected tests according to ofborg logs (https://logs.nix.ci/?attempt_id=4ccd72b3-a9eb-40d4-8b8e-3c9ce03e9b53&key=nixos%2Fnixpkgs.150885).
