From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatorm.cargoBuildHook: don't let cargo strip
Date: Wed, 07 Jun 2023 18:38:18 +0000
Message-ID: <236490.r1468329371@nixpkgs.nixlore.dev>
In-Reply-To: <236490@nixpkgs.nixlore.dev>
References: <236490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236490#pullrequestreview-1468329371
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It makes sense to me: it's how we tell `cargo` to respect the value of the `dontStrip` flag and fix `separateDebugInfo` at the same time.

Reviewed-by: tjni <tjni@users.noreply.github.com>
