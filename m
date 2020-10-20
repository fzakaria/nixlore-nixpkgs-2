From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: order after nss-lookup.target
Date: Tue, 20 Oct 2020 21:49:04 +0000
Message-ID: <99901.c713159784@nixpkgs.nixlore.dev>
In-Reply-To: <99901@nixpkgs.nixlore.dev>
References: <99901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99901#issuecomment-713159784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we need to rebuild unbound with `--enable-systemd`, since it apparently does support socket activation. https://github.com/NLnetLabs/unbound/blob/master/contrib/unbound.socket.in
