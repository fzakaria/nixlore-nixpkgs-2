From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-deny: 0.7.0 -> 0.8.5
Date: Fri, 31 Jul 2020 22:28:42 +0000
Message-ID: <94367.c667412277@nixpkgs.nixlore.dev>
In-Reply-To: <94367@nixpkgs.nixlore.dev>
References: <94367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94367#issuecomment-667412277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer the issue is reproducible with 0.7.1 and 0.7.2 when building the sources in a git checkout where all dependencies are fetched using `cargo vendor`, so the vendoring seems to be the culprit.

For me it'd be fine to skip the test for now as it's an upstream bug, however we should report this problem to the developers.
