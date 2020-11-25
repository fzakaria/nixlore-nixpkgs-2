From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraConfig
Date: Wed, 25 Nov 2020 11:13:17 +0000
Message-ID: <103323.c733642225@nixpkgs.nixlore.dev>
In-Reply-To: <103323@nixpkgs.nixlore.dev>
References: <103323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103323#issuecomment-733642225
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you require them to be dynamic? Otherwise you could generate them with the help of nix.

If the users could be generated from Nix-created user accounts with
`isNormalUser = true`, I would love to adopt such a
solution. Additionally ensuring that if I add an account later, it will
get access to Nextcloud.

Passwords may be set later or just reset - I have a mail server on my
machine, so I'm able to send and accept mail, including securely
resetting passwords. So I guess to enter for the first time the user has
to log in to shell and look in their Maildir for the password reset
link?

---
Sincerely,
Vika
