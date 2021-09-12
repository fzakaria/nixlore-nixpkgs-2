From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csvs-to-sqlite: linking `click` version `7` explicitly to pass build
Date: Sun, 12 Sep 2021 00:00:32 +0000
Message-ID: <137442.c917506003@nixpkgs.nixlore.dev>
In-Reply-To: <137442@nixpkgs.nixlore.dev>
References: <137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137442#issuecomment-917506003
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could only use this approach if csvs-to-sqlite would be no python package.

Yes, there's no reason for this to be in `pythonPackages`.

However, `watson` isn't doing this well at all. I'm making a PR to improve it.
