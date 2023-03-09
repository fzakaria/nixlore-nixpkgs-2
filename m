From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 5.1.1 -> 5.3.1
Date: Thu, 09 Mar 2023 19:12:04 +0000
Message-ID: <217329.c1462629420@nixpkgs.nixlore.dev>
In-Reply-To: <217329@nixpkgs.nixlore.dev>
References: <217329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217329#issuecomment-1462629420
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this PR is triggering IFD, I would guess it's because of [this line getting removed](https://github.com/NixOS/nixpkgs/pull/217329/files#diff-631b0892eaefa8badbcde1930c91a15c2cdad23d9be72e1c89dbe4aef0531751L95), and we have to keep the local yarn.nix
