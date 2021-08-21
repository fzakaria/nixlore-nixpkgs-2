From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: drop imagemagick dependency
Date: Sat, 21 Aug 2021 06:14:54 +0000
Message-ID: <135031.r735471525@nixpkgs.nixlore.dev>
In-Reply-To: <135031@nixpkgs.nixlore.dev>
References: <135031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135031#pullrequestreview-735471525
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

probably would be good to have another `passthru.test` which tests everything it can. But removing imagemagick (and all dependencies) is a pretty big win for such a commonly used package

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
