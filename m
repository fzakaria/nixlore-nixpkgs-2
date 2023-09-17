From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd services should allow wildcards in some attributes like `requiredBy`
Date: Sun, 17 Sep 2023 10:40:34 +0000
Message-ID: <254946.c1722447933@nixpkgs.nixlore.dev>
In-Reply-To: <254946@nixpkgs.nixlore.dev>
References: <254946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254946#issuecomment-1722447933
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... you right, I'm very sorry, it works with eg. `journalctl -u acme*.service` and a few other select things, but I must have imagined using in requiredBy. :eyes: Kinda disappointing.
