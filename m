From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Tue, 22 Aug 2023 14:37:06 +0000
Message-ID: <248777.c1688315314@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1688315314
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you suggest that the only secure way to add an environment variable for the interpreter is to add it to upstream glibc and make ensure that the upstream maintainer is aware of it in version bumping, like https://github.com/NixOS/nixpkgs/pull/248547 ?
