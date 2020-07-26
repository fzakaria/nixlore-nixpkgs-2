From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] python: aiohue: 1.10.1 -> 2.1.0
Date: Sun, 26 Jul 2020 10:45:33 +0000
Message-ID: <93898.c663972218@nixpkgs.nixlore.dev>
In-Reply-To: <93898@nixpkgs.nixlore.dev>
References: <93898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93898#issuecomment-663972218
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My problem with this backport is, that home-assistant 0.104.3, which is the latest version in 20.03, still pins aiohue to 1.10.1.

https://github.com/home-assistant/core/blob/0.104.3/homeassistant/components/hue/manifest.json#L6

Have you tested, whether this change makes it work?
