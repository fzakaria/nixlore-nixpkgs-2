From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Wed, 28 Sep 2022 02:42:58 +0000
Message-ID: <191829.r1122938129@nixpkgs.nixlore.dev>
In-Reply-To: <191829@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#pullrequestreview-1122938129
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks good on your part. I tested on aarch64-darwin and ran into an issue.

There are also issues with ugly rendering on the official Nvidia drivers and Linux. There doesn't appear to be a fix available from upstream yet. Maybe this should wait until then.

Especially considering the Nvidia driver and that there is no brokenness in the current version, I would veto backporting this.
