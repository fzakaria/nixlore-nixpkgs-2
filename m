From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Thu, 18 May 2023 10:00:21 +0000
Message-ID: <231502.c1552822555@nixpkgs.nixlore.dev>
In-Reply-To: <231502@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#issuecomment-1552822555
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am aware of how secure password storage works, as can be seen from my other security-related public repos. When I implemented Portunus, support for non-trash hash functions was not widespread in openldap, so SSHA was literally the best without adding a "compile custom openldap plugins" step to the installation instructions.

If the situation in openldap has improved, a PR to switch to a better default hash would be highly appreciated, given that I currently don't have enough energy in me to do lots of maintenance on my private projects on top of work.
