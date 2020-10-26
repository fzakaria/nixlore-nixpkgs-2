From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types.nix: fix missing inherit
Date: Mon, 26 Oct 2020 09:45:13 +0000
Message-ID: <101743.c716433695@nixpkgs.nixlore.dev>
In-Reply-To: <101743@nixpkgs.nixlore.dev>
References: <101743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101743#issuecomment-716433695
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging.

I'm not really sure, but I think in the last few months ofborg has started marking commits as failed while they're in its queue and then changing them to succeeded once the evaluations succeed, as opposed to the former behavior where it would log itself as having "started" the check even though it was actually just queued in the backlog.

I assumed the change was made because some kind of problem was occurring when github checks were in the running state for too long, or something. But I guess it also means that now if you merge a PR before ofborg gets to it, the commit will be marked as failing forever (?). Oh well.
