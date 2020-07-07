From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: 0.10.0 -> 0.10.3, enable same features as upstream
Date: Tue, 07 Jul 2020 13:57:22 +0000
Message-ID: <89668.c654881192@nixpkgs.nixlore.dev>
In-Reply-To: <89668@nixpkgs.nixlore.dev>
References: <89668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89668#issuecomment-654881192
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tags are not showing up under `build_tags` with `lncli version`

It's causing issues with software like lightning loop which checks build tags before starting.
