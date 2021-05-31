From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Mon, 31 May 2021 14:17:13 +0000
Message-ID: <123053.c851521286@nixpkgs.nixlore.dev>
In-Reply-To: <123053@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#issuecomment-851521286
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This rather unexpected broke my atoprc because `programs.atop.enable` did not previously exist, but is now required to build it. Given this is a breaking change, it should probably *at least* get a mention in the NixOS release notes, if not an automated warning (although given the nature of the change, I don't think that could be cleanly done).
