From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-instrumentation.nix: Fix evaluation error
Date: Tue, 18 Aug 2020 10:29:45 +0000
Message-ID: <95584.c675398994@nixpkgs.nixlore.dev>
In-Reply-To: <95584@nixpkgs.nixlore.dev>
References: <95584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95584#issuecomment-675398994
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This condition is not quite correct unfortunately as `options` points to `lib.options` here due to `with lib;`. See #95743.
