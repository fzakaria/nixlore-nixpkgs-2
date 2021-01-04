From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Mon, 04 Jan 2021 11:43:00 +0000
Message-ID: <101071.r560967736@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#pullrequestreview-560967736
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.
I noticed that the apparmor output files of ping are marked as executable, I guess this is just the default behaviour of `install -D` and not on purpose (the mode can be overwritten with `-m 644`).

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
