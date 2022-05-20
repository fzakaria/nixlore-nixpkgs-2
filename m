From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Fix broken error suppression in setup script
Date: Fri, 20 May 2022 22:37:23 +0000
Message-ID: <171227.c1133438820@nixpkgs.nixlore.dev>
In-Reply-To: <171227@nixpkgs.nixlore.dev>
References: <171227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171227#issuecomment-1133438820
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arnottcr has confirmed for me that `app:enable` will install all other apps when one or more fail to install.  Simply removing comment from the code.
