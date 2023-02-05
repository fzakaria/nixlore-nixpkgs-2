From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: rename several settings
Date: Sun, 05 Feb 2023 20:28:08 +0000
Message-ID: <211991.c1418257069@nixpkgs.nixlore.dev>
In-Reply-To: <211991@nixpkgs.nixlore.dev>
References: <211991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211991#issuecomment-1418257069
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How hard do you think it would be to reconcile both, e.g., have ssh and sshd use the same config (at least partially).

There is no reason to seek equality between them. One is a server/daemon, other is a client. They are different programs to different (albeit related) purposes.

It would be as silly as to try to force Apache and Firefox to use the same configfile.

I like/prefer the use of structured `settings` mimicking the configfile. And there are similar but different options between ssh and sshd, like `forwardX11` and `x11Forwarding`...
