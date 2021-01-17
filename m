From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 17 Jan 2021 20:24:57 +0000
Message-ID: <109561.c761874063@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-761874063
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The RFC doesn't prohibit explicitly defined options in the settings-submodule: in some cases I'd prefer to have explicit options set, at least for e.g. network ports.

On the contrary, I find modules where all the configuration is dumped into a `settings` option pretty sad. I think there should be NixOS options for the most frequently used and mandatory settings. The type system and assertions are extremely useful for catching common errors, plus they can also provide a bit of documentation with examples.
