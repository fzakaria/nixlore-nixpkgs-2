From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Thu, 09 Feb 2023 20:53:57 +0000
Message-ID: <215137.c1424824774@nixpkgs.nixlore.dev>
In-Reply-To: <215137@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#issuecomment-1424824774
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @azahi The `vendor/` thing is weird, I can try to clean my Nix store and try to force it to appear but I don’t really know that much about Go so any suggestions would be appreciated. (The base of this PR is the somewhat stale Nixpkgs commit my system is on, if that helps.)

You can set `vendorHash` to `null`. As per error log:
> vendor folder is empty, please set 'vendorHash = null;' or 'vendorSha256 = null;' in your expression
