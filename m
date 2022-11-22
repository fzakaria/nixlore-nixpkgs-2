From: "joshchngs" <joshchngs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Tue, 22 Nov 2022 21:40:22 +0000
Message-ID: <201268.c1324268986@nixpkgs.nixlore.dev>
In-Reply-To: <201268@nixpkgs.nixlore.dev>
References: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268#issuecomment-1324268986
X-GitHub-Login: joshchngs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this [problem with dejagnu](https://github.com/NixOS/nixpkgs/pull/185569#issuecomment-1229005804). Nothing to do with the targetPrefix though, it's the same without changes. I don't understand the issue, and my flake appears to still build OK against this version. Pushing anyway, assuming CI will stop if there's an issue.

Edit: also rebased onto recent staging
