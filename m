From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Sun, 20 Aug 2023 14:37:45 +0000
Message-ID: <248972.c1685301259@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1685301259
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the systemd system services to work, users will need to add the two daemon derivations to `systemd.packages` in their config. This could also be done in a module so it only requires one option to be flicked on… but I remember seeing complaints awhile ago about modules that are too basic, dunno if there was ever a consensus on that.

I decided to give this a try and it never launched the services on its own. I think this is https://github.com/NixOS/nixpkgs/issues/81138. In light of this, we should prolly add a module to handle this. I'll look into it.
