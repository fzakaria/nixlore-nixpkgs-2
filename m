From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME's systemd hardening conf make cert renewal fails for webroots outside of `/var/lib/acme`
Date: Fri, 24 Sep 2021 10:53:00 +0000
Message-ID: <139310.c926533228@nixpkgs.nixlore.dev>
In-Reply-To: <139310@nixpkgs.nixlore.dev>
References: <139310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139310#issuecomment-926533228
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could add the webroots to the ReadWritePaths config. Could this backfire in some way?

I think we should go that route, I can't imagine this to backfire, since it could write to that location before, too.
