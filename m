From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znc: fixed chown not working after hardening
Date: Fri, 21 May 2021 11:22:19 +0000
Message-ID: <123883.c845881419@nixpkgs.nixlore.dev>
In-Reply-To: <123883@nixpkgs.nixlore.dev>
References: <123883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123883#issuecomment-845881419
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would rather use `cp --no-preserve=ownership`.

Changed to this and tested if it works. Seems to be OK! Dropped the chown I had added.
