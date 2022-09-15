From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] varnish72: init at 7.2.0
Date: Thu, 15 Sep 2022 19:49:06 +0000
Message-ID: <191331.c1248539708@nixpkgs.nixlore.dev>
In-Reply-To: <191331@nixpkgs.nixlore.dev>
References: <191331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191331#issuecomment-1248539708
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There may not be an explicit nixos test for this (would be lovely to have one though) but we could still add `nixosTests.prometheus-exporters.varnish` to `passthru.tests` - it does at least appear to spin it up.
