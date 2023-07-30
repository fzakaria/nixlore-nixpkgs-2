From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: 2.2.23 -> 2.3.3
Date: Sun, 30 Jul 2023 12:27:58 +0000
Message-ID: <243489.c1657127245@nixpkgs.nixlore.dev>
In-Reply-To: <243489@nixpkgs.nixlore.dev>
References: <243489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243489#issuecomment-1657127245
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming that the this PR is blocked by the `aarch64-darwin` test?

No, not necessarily. It probably just went under in the noise of all the other open PRs. Sorry for that.
In case this happens in the future again (which it probably will, because nixpkgs lol), I'd recommend posting the link in https://discourse.nixos.org/t/prs-ready-for-review/

A lot of committer (and non-commiters) watch that discourse topic and will get your attention that way.
And yes, this was originally intended as a hotfix... and is still with us in 2023...

> Is there a known reason that this check is still in queue after more than 6 days?

Yeah, ofborg (on aarch64-ofborg) is currently having issues and the person who has access to that infra and is the one who usually fixes such issue is on vacation rn.

Essentially a [Bus factor](https://en.wikipedia.org/wiki/Bus_factor) of one, I know, also not great.

---

Anyhow, thanks to both of you! :)
lgtm
