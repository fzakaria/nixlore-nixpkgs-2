From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-21.11] types.singleLineStr: strings that don't contain '\n'"
Date: Thu, 17 Feb 2022 16:28:35 +0000
Message-ID: <160474.r886228444@nixpkgs.nixlore.dev>
In-Reply-To: <160474@nixpkgs.nixlore.dev>
References: <160474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160474#pullrequestreview-886228444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds good. The main rule for backports is that they shouldn't break anything, which this did. @Julow But I think that's unrelated to whether the change is in `/lib`

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
