From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Thu, 18 Feb 2021 14:13:34 +0000
Message-ID: <113303.c781371846@nixpkgs.nixlore.dev>
In-Reply-To: <113303@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#issuecomment-781371846
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The mailer is specified through the NixOS option `services.smartd.notifications.mail.mailer`:

Are you sure that this is what smartd uses mailutils for? The package provides way more feature than just mail injection.
