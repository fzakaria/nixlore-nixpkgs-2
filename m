From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: rename & expose builders
Date: Sat, 29 Apr 2023 03:01:19 +0000
Message-ID: <228467.r1406797210@nixpkgs.nixlore.dev>
In-Reply-To: <228467@nixpkgs.nixlore.dev>
References: <228467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228467#pullrequestreview-1406797210
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, perhaps the added passthru attributes should be added in `default.nix` with `overrideAttrs`?

That way, `flutter.nix` does not need to worry about choices made in `default.nix`.
