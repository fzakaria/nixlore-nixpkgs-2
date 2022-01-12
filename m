From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: make ssl_dh optional
Date: Wed, 12 Jan 2022 20:44:05 +0000
Message-ID: <152367.c1011436195@nixpkgs.nixlore.dev>
In-Reply-To: <152367@nixpkgs.nixlore.dev>
References: <152367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152367#issuecomment-1011436195
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, especially if we merge it like this. Maybe it's easier to just go the new option (e.g. `enableDH`) route, tbh.

On one hand, DHE is old and shouldn't be used, on the other hand, just merging this, assuming people ignore the (yet to be written) release notes entry and don't adapt their config, will lead to them having worse security.
