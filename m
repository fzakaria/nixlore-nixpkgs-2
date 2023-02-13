From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Mon, 13 Feb 2023 18:42:23 +0000
Message-ID: <216142.c1428468119@nixpkgs.nixlore.dev>
In-Reply-To: <216142@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#issuecomment-1428468119
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know you can just link to a diff on GitHub? Also, you can add highlights to a diff by writing `diff` after first triple backticks.

My question would be, which steps are necessary on Macos? Because those could just be extracted out into a separate phase that would the be called by `runHook`.
