From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rinetd: init at 0.73
Date: Fri, 23 Jun 2023 10:36:44 +0000
Message-ID: <234520.r1494896034@nixpkgs.nixlore.dev>
In-Reply-To: <234520@nixpkgs.nixlore.dev>
References: <234520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234520#pullrequestreview-1494896034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, with the change below to fix the build.

In general you shouldn't call `./configure` yourself; you should let `stdenv.mkDerivation` do that for you, because that way it does all sorts of important stuff like add the `configureFlags`.

Reviewed-by: ghost <ghost@users.noreply.github.com>
