From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_15: init at 1.15.0
Date: Sun, 29 Oct 2023 12:34:17 +0000
Message-ID: <238583.c1784093739@nixpkgs.nixlore.dev>
In-Reply-To: <238583@nixpkgs.nixlore.dev>
References: <238583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238583#issuecomment-1784093739
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason why the default elixir version was left at 1.14?

@scvalex From my PR description:

> Changing the default version of elixir to 1.15 produces build failures in the following downstream packages...

Whether it's okay to PR such a change, I don't have any authority or opinion on. If you do start one, making sure that the affected packages either still build successfully or pin to 1.14 should probably be part of the changeset.
