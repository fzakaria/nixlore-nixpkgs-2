From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Sun, 23 Jul 2023 23:31:32 +0000
Message-ID: <218923.r1542419537@nixpkgs.nixlore.dev>
In-Reply-To: <218923@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#pullrequestreview-1542419537
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me now, thank you so much!

I'll open a new issue to separately investigate why npm is buggy and not removing top-level deps when pruning (there is an upstream bug about it, but we should be able to work around it, since the npm folks generally aren't interested in fixing these sorts of bugs...)

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
