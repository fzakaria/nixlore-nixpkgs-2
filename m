From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: add aarch64-darwin to platforms list
Date: Tue, 01 Nov 2022 14:40:19 +0000
Message-ID: <198827.r1163452302@nixpkgs.nixlore.dev>
In-Reply-To: <198827@nixpkgs.nixlore.dev>
References: <198827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198827#pullrequestreview-1163452302
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

IMO this is fine. Even if running through Rosetta the point is that the package works correctly on the platform, and this can allow for other packages to now depend on purescript on aarch64-darwin.

Reviewed-by: siraben <siraben@users.noreply.github.com>
