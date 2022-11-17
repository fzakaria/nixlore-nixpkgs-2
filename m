From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scapy: remove coverage,tox dependency
Date: Thu, 17 Nov 2022 22:39:05 +0000
Message-ID: <201409.c1319300190@nixpkgs.nixlore.dev>
In-Reply-To: <201409@nixpkgs.nixlore.dev>
References: <201409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201409#issuecomment-1319300190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not provide a short reasoning for this in the commit message body?

Because then I would have gotten feedback in 5 PRs to update the message and would need to update 20 or so PRs.

The reason is basically that we never want to collect coverage and tox is unused. This also removes needless rebuilds when updating those.
