From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Wed, 22 Feb 2023 00:31:13 +0000
Message-ID: <213816.r1308351314@nixpkgs.nixlore.dev>
In-Reply-To: <213816@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#pullrequestreview-1308351314
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I suggest two minor improvements.
If you feel moving the `.strip()` around doesn't really improve the code readability, just leave it as-is.

When the merge conflict is addressed, this is good to go. I think you just need to remove `nixos/doc/manual/from_md/release-notes/rl-2305.section.xml` for that.

Reviewed-by: Luflosi <Luflosi@users.noreply.github.com>
