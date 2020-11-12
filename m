From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea cannot use Postfix sendmail
Date: Thu, 12 Nov 2020 15:55:41 +0000
Message-ID: <103446.c726166551@nixpkgs.nixlore.dev>
In-Reply-To: <103446@nixpkgs.nixlore.dev>
References: <103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103446#issuecomment-726166551
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur I completely agree with your line of thinking. Recently I have [been](https://github.com/NixOS/nixpkgs/pull/100060) [filling](https://github.com/NixOS/nixpkgs/pull/100063) [PRs](https://github.com/NixOS/nixpkgs/pull/100892) ([and encouraging others to do so was well](https://github.com/NixOS/nixpkgs/pull/102202#pullrequestreview-521135465)) to have NixOS modules use units provided by upstream projects, as well as make changes upstream instead of our tree. I think this is the best way forward.

In the case of `gitea` the upstream unit is just an example and recommended values can vary depending on configuration. Unfortunately this means we can't directly include it, but we can make sure we track changes in it from release to release being sure to stick close to what upstream suggests.
