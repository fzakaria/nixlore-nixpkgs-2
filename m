From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix permissions on state directory
Date: Wed, 01 Jun 2022 15:23:32 +0000
Message-ID: <175729.c1143751439@nixpkgs.nixlore.dev>
In-Reply-To: <175729@nixpkgs.nixlore.dev>
References: <175729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175729#issuecomment-1143751439
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll get in touch with MITRE (who assigned the CVE on my request) to get the data public, since we've effectively disclosed it by opening this PR.

The permissions are handled elsewhere for debian:

https://github.com/jellyfin/jellyfin/blob/4e9ffd37a9ece5819ce805bf343e6b3329c08fa7/debian/postinst#L48-L50
