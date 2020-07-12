From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 12:07:26 +0000
Message-ID: <92936.c657213094@nixpkgs.nixlore.dev>
In-Reply-To: <92936@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#issuecomment-657213094
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any context/docs on why `yubikey-agent` is fine to discover `pinentry` from `$PATH`, whereas `gpg-agent.conf` insists on absoulte paths?

I did some digging in https://github.com/NixOS/nixpkgs/pull/90214#issuecomment-652487240, so would be nice to hear @FiloSottile's opinion on that as well :-)
