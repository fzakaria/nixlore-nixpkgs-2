From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Mon, 10 Jun 2024 08:00:44 +0000
Message-ID: <258058.c2157604351@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-2157604351
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you cherry pick [these changes](https://github.com/bb2020/nixpkgs/commit/b4ba876eaeae6cc5a0ef9bade1c43650a3d0baa6) into your PR?

I decided to change this PR a bit after the [discussion on discourse](https://discourse.nixos.org/t/how-to-introduce-a-breaking-version-bump/46746/1) and these changes maybe don't fit now. Perhaps you can submit a PR where the new settings you introduce change their default value based on the version of `cfg.package`?
