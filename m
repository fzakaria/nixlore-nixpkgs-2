From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Thu, 31 Dec 2020 10:19:48 +0000
Message-ID: <103902.c752915496@nixpkgs.nixlore.dev>
In-Reply-To: <103902@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#issuecomment-752915496
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need the spamd-init service at all any more, then? All it does is create a state directory and do an update, so couldn’t it be replaced by a systemd `StateDirectory` and the update service?
