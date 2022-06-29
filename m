From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird*: 91.11.0 -> 102.0
Date: Wed, 29 Jun 2022 12:25:36 +0000
Message-ID: <179510.c1169917150@nixpkgs.nixlore.dev>
In-Reply-To: <179510@nixpkgs.nixlore.dev>
References: <179510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179510#issuecomment-1169917150
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it will have the same support boundaries as FF 91 ESR, so we'll need to backport 102 and then make a switch at some point. That means having both until 91 ESR goes EOL is probably reasonable.
