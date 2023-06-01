From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (UPDATE: user error) Using `clang++` or `clang` from nixpkgs inside a flake environment on `aarch64-darwin` results in libraries not being found
Date: Thu, 01 Jun 2023 18:17:44 +0000
Message-ID: <234075.c1572564776@nixpkgs.nixlore.dev>
In-Reply-To: <234075@nixpkgs.nixlore.dev>
References: <234075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234075#issuecomment-1572564776
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[That](https://github.com/NixOS/nixpkgs/issues/234075#issuecomment-1568883766) ended up being the case. This is not a nixpkgs issue.

EDIT: I was referencing that it was a user-error or bug related to another application. The problem was that `NIX_*` variables were explicitly unavailable within the other application.
