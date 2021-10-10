From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] nextcloud: 20.0.12 -> 20.0.13, 21.0.4 -> 21.0.5, 22.1.1 -> 22.2.0
Date: Sun, 10 Oct 2021 07:27:30 +0000
Message-ID: <140181.c939422451@nixpkgs.nixlore.dev>
In-Reply-To: <140181@nixpkgs.nixlore.dev>
References: <140181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140181#issuecomment-939422451
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MariaDB fix probably shouldn't have been backported, since 21.05 doesn't have 10.6 and the warning refers to 21.11, this confused me a bit :sweat_smile:
