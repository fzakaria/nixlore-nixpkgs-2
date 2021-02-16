From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saml2aws: 2.27.1 -> 2.28.0
Date: Tue, 16 Feb 2021 12:33:24 +0000
Message-ID: <113299.c779808154@nixpkgs.nixlore.dev>
In-Reply-To: <113299@nixpkgs.nixlore.dev>
References: <113299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113299#issuecomment-779808154
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113299` at 09d862ab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- saml2aws <https://gist.github.com/59937b5c5b10458feb2a2e89d89c0704>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/saml2aws/default.nix:21:3:
```
   |
21 |   buildFlagsArray = ''
   |   ^
```
