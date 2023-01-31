From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: conditionalize the nonexistent sysroot hack
Date: Tue, 31 Jan 2023 08:06:55 +0000
Message-ID: <213738.r1276659719@nixpkgs.nixlore.dev>
In-Reply-To: <213738@nixpkgs.nixlore.dev>
References: <213738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213738#pullrequestreview-1276659719
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think `--sysroot=/nix/store/does/not/exist` can be used as is without addressing library search paths and include search paths.
