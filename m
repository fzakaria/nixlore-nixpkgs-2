From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Thu, 20 May 2021 05:03:16 +0000
Message-ID: <120141.c844696496@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-844696496
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what edolstra is referring to by the term experimental is not that the feature in it's current state is unreliable, but the fact that the feature is still subject to change. For example there are still discussions going on about changing the output format of flake.nix.
If this is going to happen, then the current nix will not be compatible anymore with future flakes and the opposite way round.

Thinking about that, I can understand that it would be very undesirable if someone accidentally starts depending on flakes without knowing this.
