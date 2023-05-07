From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exercism is not included in the `PATH`
Date: Sun, 07 May 2023 15:21:37 +0000
Message-ID: <230419.c1537467098@nixpkgs.nixlore.dev>
In-Reply-To: <230419@nixpkgs.nixlore.dev>
References: <230419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230419#issuecomment-1537467098
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I included the package in `libraries` available for `nix-ld` instead of `packages` prop.
It works now.
