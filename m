From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.4.1 -> 0.5.0
Date: Sat, 23 Apr 2022 03:53:48 +0000
Message-ID: <164039.c1107353811@nixpkgs.nixlore.dev>
In-Reply-To: <164039@nixpkgs.nixlore.dev>
References: <164039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164039#issuecomment-1107353811
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmm, not sure if you will know why, but on darwin, compilation fails with
```
The following warnings were emitted during compilation:warning: wrapper.cpp:142:41: error: use of undeclared identifier 'requireGcStore'warning:         for (auto &[storepath, links] : findroots(store)) {warning:                                         ^warning: wrapper.cpp:21:26: note: expanded from macro 'findroots'warning: #define findroots(store) requireGcStore(*store).findRoots(false)warning:                          ^warning: 1 error generated.
```
