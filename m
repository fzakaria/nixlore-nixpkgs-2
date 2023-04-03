From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add support for Rustls backend
Date: Mon, 03 Apr 2023 06:48:13 +0000
Message-ID: <224243.c1493771556@nixpkgs.nixlore.dev>
In-Reply-To: <224243@nixpkgs.nixlore.dev>
References: <224243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224243#issuecomment-1493771556
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.withFeature` adds `--with-...` or `--without-...` depending on the case so even when the backend is not enabled it causes a rebuild.
