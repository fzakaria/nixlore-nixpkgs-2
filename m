From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Thu, 18 Feb 2021 13:03:42 +0000
Message-ID: <113303.c781328925@nixpkgs.nixlore.dev>
In-Reply-To: <113303@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#issuecomment-781328925
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What makes you say that the NixOS module does not require smartd to be built with the mailutils dependency?

The mailer is specified through the NixOS option `services.smartd.notifications.mail.mailer`:

https://search.nixos.org/options?channel=20.09&show=services.smartd.notifications.mail.mailer&from=0&size=50&sort=relevance&query=smartd
