From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bob: add completion
Date: Wed, 20 Sep 2023 18:39:24 +0000
Message-ID: <256341.r1636282881@nixpkgs.nixlore.dev>
In-Reply-To: <256341@nixpkgs.nixlore.dev>
References: <256341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256341#pullrequestreview-1636282881
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nit: that postInstall snippet should probably not be done when cross-compiling (because that'll fail).

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
