From: "qb42" <qb42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Thu, 05 Jan 2023 20:00:33 +0000
Message-ID: <199705.c1372671101@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1372671101
X-GitHub-Login: qb42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great, I was just looking for an option to do exactly this.

I do have a couple of questions:
1. Do you plan to change the default homeMode to something like 0750?
2. How will the gid be chosen? I believe in other distros it matches the uid if possible.
