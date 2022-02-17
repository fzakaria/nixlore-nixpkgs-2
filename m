From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 19:08:25 +0000
Message-ID: <157056.c1043315559@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1043315559
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or alternatively have the type of `lib` be `types.raw` directly. That type also only allows a single definition (but you can override it with `mkForce`). Then it won't be checked to be an attribute set, but that's not terrible imo

It won't produce an explanation like `unique` does and it doesn't complain when it's accidentally a function (forgotten arg) or a path (forgotten `import`) etc. https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1043296408 seems better.
