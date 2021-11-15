From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Mon, 15 Nov 2021 12:56:10 +0000
Message-ID: <143820.c968883286@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-968883286
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, in an ideal world we'd have the jobserver as part of nix-daemon and have nix-daemon itself pull tokens for the jobs it starts. that's a whole lot of work we're not willing to do yet though while it's not proven that there's interest in this feature :D
