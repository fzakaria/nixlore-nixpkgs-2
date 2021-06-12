From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove empty go vendor deps
Date: Sat, 12 Jun 2021 19:13:14 +0000
Message-ID: <126682.c860096729@nixpkgs.nixlore.dev>
In-Reply-To: <126682@nixpkgs.nixlore.dev>
References: <126682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126682#issuecomment-860096729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we blacklist that hash and throw an error if it is used?

I would make it a lint check instead in nixpkgs-hammering instead.
