From: "iivvaannxx" <iivvaannxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Fri, 10 Mar 2023 18:47:27 +0000
Message-ID: <217476.c1464240474@nixpkgs.nixlore.dev>
In-Reply-To: <217476@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#issuecomment-1464240474
X-GitHub-Login: iivvaannxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I tried your pull request in a custom `flake.nix` file to install turbo in a `devShell`. It builds and works as expected, until I try to run `turbo dev` on a default project created with `pnpx create-turbo@latest`.

```
> turbo run dev

thread ‘main’ panicked at ‘Failed to execute turbo.: Os { code: 2, kind: NotFound, message: “No such file or directory” }’ crates/turborepo/src/main.rs:50:10
```

Do you have any clue and why this could be happening?
