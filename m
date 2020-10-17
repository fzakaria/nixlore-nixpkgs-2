From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtest pkg-config file contains wrong include path
Date: Sat, 17 Oct 2020 20:36:47 +0000
Message-ID: <100834.c711077027@nixpkgs.nixlore.dev>
In-Reply-To: <100834@nixpkgs.nixlore.dev>
References: <100834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100834#issuecomment-711077027
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've opened https://github.com/NixOS/nixpkgs/pull/100873

I've also tried adding @danieldk's `validatePkgConfig` to the `nativeBuildInputs` but I got this error:

```
/nix/store/qjjipl9hpqppxbflirsykmhysq2kgx7j-validate-pkg-config/nix-support/setup-hook: line 16: [: -eq: unary operator expected
```
