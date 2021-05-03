From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Mon, 03 May 2021 18:59:06 +0000
Message-ID: <120800.c831464538@nixpkgs.nixlore.dev>
In-Reply-To: <120800@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#issuecomment-831464538
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb @mweinelt I separated all the bash prompt plugins into separate modules, what do you think? I decided to add a new internal `promptPluginInit` option, since if `promptInit` is manually defined, it would override the plugin init.
