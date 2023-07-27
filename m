From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] nixos/mosquitto: leverage systemd credentials
Date: Thu, 27 Jul 2023 05:50:27 +0000
Message-ID: <245559.c1652952043@nixpkgs.nixlore.dev>
In-Reply-To: <245559@nixpkgs.nixlore.dev>
References: <245559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245559#issuecomment-1652952043
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it also doesn't _fix_ anything, or add features that are needed for something else. as such we'll not backport it until there's a demonstrable need.

1. It does fix something: it allows the specified files not to set special ownership/permission
2. That is not a rule against [Criteria for Backporting changes](https://github.com/NixOS/nixpkgs/blob/798c88ed4a48b0aaccc764286d87ea0c7039ffff/CONTRIBUTING.md#criteria-for-backporting-changes):
     > Anything that does not cause user or downstream dependency regressions can be backported.

Can you re-open?
