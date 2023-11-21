From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package npm separately, or allow override in nodejs packages
Date: Tue, 21 Nov 2023 19:52:18 +0000
Message-ID: <129632.c1821583980@nixpkgs.nixlore.dev>
In-Reply-To: <129632@nixpkgs.nixlore.dev>
References: <129632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129632#issuecomment-1821583980
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The quick "fix" was to add nodePackages.npm explicitly (and before node), but suspect this might have other implications/have limited applicability.

If this provided a fix to get the desired version of npm, that would only be by coincidence based on the version bundled with that particular version of nodejs.
