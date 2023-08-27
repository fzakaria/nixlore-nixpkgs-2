From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-users-groups: add support for account expiry
Date: Sun, 27 Aug 2023 16:43:38 +0000
Message-ID: <246772.c1694711229@nixpkgs.nixlore.dev>
In-Reply-To: <246772@nixpkgs.nixlore.dev>
References: <246772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246772#issuecomment-1694711229
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks cross-compiled NixOS because `DateTime` depends on `Testutf8`, which doesn't cross-compile, see: #198548
