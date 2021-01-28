From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Thu, 28 Jan 2021 22:24:00 +0000
Message-ID: <106857.c769439229@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-769439229
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming you're using the default webroot for certs, can you check the permissions and ownership of `/var/lib/acme/acme-challenges/.well-known/acme-challenge` from acme-challenges up to the end? I suspect, due to this https://github.com/NixOS/nixpkgs/pull/106857#discussion_r551013681, that your webroot permissions may be wrong. Please collect that and report back, we can work on a fix from there.
