From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Tue, 13 Jul 2021 15:16:48 +0000
Message-ID: <129503.c879178093@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-879178093
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the binary pgo data takes us further away from the source build we are trying to achieve here. If people want the quick and easy solution they can already use `firefox-bin` instead. Let's please keep this difference intact.

I'm strongly pro generating the pgo data ourselves if possible.
