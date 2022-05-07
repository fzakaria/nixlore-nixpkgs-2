From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.58.0 -> 1.58.1
Date: Sat, 07 May 2022 20:20:43 +0000
Message-ID: <171775.c1120282697@nixpkgs.nixlore.dev>
In-Reply-To: <171775@nixpkgs.nixlore.dev>
References: <171775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171775#issuecomment-1120282697
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch release includes a fix to the Debian packages, installing the
systemd and cache_memory extra package groups, which were incorrectly
omitted in v1.58.0. This primarily prevented Synapse from starting
when the systemd.journal.JournalHandler log handler was configured.
See https://github.com/matrix-org/synapse/issues/12631 for further information.
>
> Otherwise, no significant changes since 1.58.0.

No need to merge. Leaving open to avoid the bot re-creating a PR.
