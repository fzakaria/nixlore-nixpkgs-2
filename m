From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Wed, 17 Feb 2021 11:14:54 +0000
Message-ID: <113303.c780485867@nixpkgs.nixlore.dev>
In-Reply-To: <113303@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#issuecomment-780485867
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just found out that there's an existing smartd module with support for email notifications that works without the mailutils dependency in the package. So I believe we can drop it without losing functionality.

https://search.nixos.org/options?channel=20.09&show=services.smartd.notifications.mail.mailer&from=0&size=50&sort=relevance&query=smartd
