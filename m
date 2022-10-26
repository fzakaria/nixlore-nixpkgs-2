From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix issues with rfc42 refactoring
Date: Wed, 26 Oct 2022 17:09:39 +0000
Message-ID: <197585.c1292350957@nixpkgs.nixlore.dev>
In-Reply-To: <197585@nixpkgs.nixlore.dev>
References: <197585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197585#issuecomment-1292350957
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/412db88df0f56b0e3a2cb199f07a3c209fd1efdb/nixos/modules/services/monitoring/grafana.nix#L1162-L1165
> 
> might be another issue, it emits a warning even if you use `$__file{...}`

Nice one! Fixed in #197940
