From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix missing timespec_get on darwin
Date: Sat, 20 Feb 2021 18:18:21 +0000
Message-ID: <113754.c782726994@nixpkgs.nixlore.dev>
In-Reply-To: <113754@nixpkgs.nixlore.dev>
References: <113754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113754#issuecomment-782726994
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR needs to target `staging` (I can help you with that if you want).

I've updated it to only target `aarch64-darwin` stdenv to avoid any rebuilds any allow it to target `master` instead. Let me know if you'd still like me to retarget `staging`.

> And could you please document the reason for this PR a bit better (also in the commit message)? I.e. does this fix the build on aarch64-darwin or is it something else (/more).

Expanded the comment and the a commit message.

> And did you verify that this doesn't break x86_64-darwin?

Not even touching `x86_64-darwin` with the latest update to be 100% sure.
