From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.stable: 455.45.01 -> 460.32.03
Date: Sun, 24 Jan 2021 02:33:52 +0000
Message-ID: <108795.c766279408@nixpkgs.nixlore.dev>
In-Reply-To: <108795@nixpkgs.nixlore.dev>
References: <108795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108795#issuecomment-766279408
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @danieldk, I observed similar errors recently but the odd thing is that rerunning the build will subsequently succeed. Seems like for some odd reason the nvidia-settings build became (or was) flaky.

EDIT: To clarify, happened twice in the last week and I try to rebuild daily at the end of the day.
