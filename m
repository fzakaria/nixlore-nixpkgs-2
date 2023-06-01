From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Thu, 01 Jun 2023 12:27:51 +0000
Message-ID: <229309.c1571963243@nixpkgs.nixlore.dev>
In-Reply-To: <229309@nixpkgs.nixlore.dev>
References: <229309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229309#issuecomment-1571963243
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean we should squash the nixos test changes into the package version bump? I don't think we have to do that.

Yes, that's what I meant. I think if we don't squash then we're leaving the repo in a broken state after the first commit.

Perhaps in this instance it doesn't matter a lot, but over time it gets annoying if we allow PRs to introduce broken in-between states -- it hurts git bisect hunting for real bugs.
