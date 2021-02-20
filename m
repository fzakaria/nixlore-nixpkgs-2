From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix missing timespec_get on darwin
Date: Sat, 20 Feb 2021 10:46:39 +0000
Message-ID: <113754.r594739880@nixpkgs.nixlore.dev>
In-Reply-To: <113754@nixpkgs.nixlore.dev>
References: <113754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113754#pullrequestreview-594739880
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR needs to target `staging` (I can help you with that if you want).

And could you please document the reason for this PR a bit better (also in the commit message)? I.e. does this fix the build on `aarch64-darwin` or is it something else (/more).

And did you verify that this doesn't break `x86_64-darwin`?
If so it should be fine.
