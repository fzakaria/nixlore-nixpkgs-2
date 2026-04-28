From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Tue, 28 Apr 2026 14:19:01 +0000
Message-ID: <208951.c4336066113@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-4336066113
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is trying to fix the issue, but confirmation is currently hard because creating a test setup that we're positive reproduces _this exact issue_ is hard: https://github.com/NixOS/nix/pull/15638

It contains detailed write-ups in the comments about what's happening and all the subtleties involved, for whoever is interested :)
