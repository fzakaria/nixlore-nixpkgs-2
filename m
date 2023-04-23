From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mautrix: 0.19.11 -> 0.19.12
Date: Sun, 23 Apr 2023 11:02:46 +0000
Message-ID: <227545.c1519035307@nixpkgs.nixlore.dev>
In-Reply-To: <227545@nixpkgs.nixlore.dev>
References: <227545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227545#issuecomment-1519035307
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading https://github.com/mautrix/python/commit/a1443a7542eca7d82148dfa9ea6a25340dccf38e correctly, it now handles the case of `bridge.encryption.delete_keys` being unset, not the other way around. And `mautrix-telegram` does run fine.
