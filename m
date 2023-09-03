From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 06:42:22 +0000
Message-ID: <253022.c1704027256@nixpkgs.nixlore.dev>
In-Reply-To: <253022@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#issuecomment-1704027256
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could `ReadWritePaths` be used additionally here? e.g.
> https://github.com/NixOS/nixpkgs/pull/104944/files#diff-572a929e370a2e0ab1489825b8070d57b62892c608be48373f59646046f0ccf7R132

In my understanding, that's covered with `ProtectSystem = "strict"`.
The root should already be mounted read-only,
with only the StateDirectory writable.
