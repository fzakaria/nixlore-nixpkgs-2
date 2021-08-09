From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add documentation for setting arbitrary secrets
Date: Mon, 09 Aug 2021 08:25:26 +0000
Message-ID: <103347.c895040171@nixpkgs.nixlore.dev>
In-Reply-To: <103347@nixpkgs.nixlore.dev>
References: <103347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103347#issuecomment-895040171
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I was not able to find any documentation [in the official docs](https://docs.mau.fi/bridges/python/telegram/index.html), probably because this was integrated only due to the PR that I referenced when opening this PR (and that contribution came from @pacien). This would suggest that setting these options with other means is not the intended method of configuration.

There's also this "long standing" issue that some configuration options are not accessible from the environment anymore: https://github.com/mautrix/telegram/issues/584
