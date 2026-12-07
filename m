From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: no playback
Date: Mon, 07 Dec 2026 22:15:59 +0000
Message-ID: <114963.c7497847041@nixpkgs.nixlore.dev>
In-Reply-To: <114963@nixpkgs.nixlore.dev>
References: <114963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114963#issuecomment-7497847041
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reporter traced it to PulseAudio running as root instead of in the user session, see this [comment](https://github.com/NixOS/nixpkgs/issues/114963#issuecomment-790542423). This is a configuration issue, not a package bug.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
