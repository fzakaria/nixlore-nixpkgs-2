From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add pinentry to systemPackages
Date: Wed, 17 Jun 2020 09:42:58 +0000
Message-ID: <90214.c645270366@nixpkgs.nixlore.dev>
In-Reply-To: <90214@nixpkgs.nixlore.dev>
References: <90214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90214#issuecomment-645270366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would just adding a pinentry to `PATH` work? IIRC the whole reason we had to do the `gpg-agent` service override was because it did not work.

There were suggestions to add a script to `${gnupg}/bin/pinentry` that would run pinentry from `PATH` when available, for cases when gpg-agent is not used.

Edit: See https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-557706889
