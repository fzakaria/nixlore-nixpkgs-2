From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: change systemd network target
Date: Sat, 01 May 2021 18:30:08 +0000
Message-ID: <120309.c830675124@nixpkgs.nixlore.dev>
In-Reply-To: <120309@nixpkgs.nixlore.dev>
References: <120309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120309#issuecomment-830675124
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like the conclusion is that we don't want to move forwards with the change in this form.

> So, may I suggest adding an option to wait for `network-online` instead of `network`?

This doesn't sound like the worst idea in the world, but that's up to the HA module maintainers.
