From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: init at 1.8.0
Date: Mon, 05 May 2025 00:15:16 +0000
Message-ID: <167076.rc2072752553@nixpkgs.nixlore.dev>
In-Reply-To: <167076.rc2072567743@nixpkgs.nixlore.dev>
References: <167076@nixpkgs.nixlore.dev> <167076.rc2072567743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167076#discussion_r2072752553
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tus-curl-upload.sh b/nixos/tests/tus-curl-upload.sh
> @@ -0,0 +1,50 @@
> +#!/usr/bin/env bash

I disagree: Then I can't easily use it for local/interactive testing when it doesn't work.
