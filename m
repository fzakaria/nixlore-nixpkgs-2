From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'environment.opt' (similar to 'environment.etc')
Date: Sun, 04 Oct 2020 20:28:45 +0000
Message-ID: <99574.c703311605@nixpkgs.nixlore.dev>
In-Reply-To: <99574@nixpkgs.nixlore.dev>
References: <99574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99574#issuecomment-703311605
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. `/etc` is very much so managed by NixOS and this flows with the nix philosophy. Managing `/opt` wouldn't really make sense under this philosophy. Since `tmpfiles.d` solves your use case nicely we can close this PR.

Thanks!
