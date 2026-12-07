From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenStack metadata fetcher fails if no user-data is available
Date: Mon, 07 Dec 2026 23:16:33 +0000
Message-ID: <126127.c7499213709@nixpkgs.nixlore.dev>
In-Reply-To: <126127@nixpkgs.nixlore.dev>
References: <126127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126127#issuecomment-7499213709
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by 413afdae6e29 ("openstack-metadata-fetcher: do not fail if no user-data is provided") and d4c502a94a03.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
