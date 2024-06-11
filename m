From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Tue, 11 Jun 2024 12:24:55 +0000
Message-ID: <258058.c2160630192@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-2160630192
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I decided to change this PR a bit after the [discussion on discourse](https://discourse.nixos.org/t/how-to-introduce-a-breaking-version-bump/46746/1) and these changes maybe don't fit now.

I see 4.00 still has some issues.

> Perhaps you can submit a PR where the new settings you introduce change their default value based on the version of `cfg.package`?

I think you should still cherry pick my changes.
They are the defaults for older version and would minimize confusion if someone switches between V3 and V4.
