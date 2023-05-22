From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `weechat-otr` fails on nixpkgs-unstable (Python 3.10)
Date: Mon, 22 May 2023 18:35:28 +0000
Message-ID: <229690.c1557708008@nixpkgs.nixlore.dev>
In-Reply-To: <229690@nixpkgs.nixlore.dev>
References: <229690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229690#issuecomment-1557708008
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, `weechat-otr` and its required crypto module is kind of outdated. This has resulted in the [`knownVulnerabilites`](https://github.com/NixOS/nixpkgs/blob/50a183182d7ae39133555414d48d5d609a28a57d/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix#L72-L75).

If anyone wants to create (upstream) patches, I'd be happy to take another look.
