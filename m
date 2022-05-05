From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R 4.2.0
Date: Thu, 05 May 2022 18:17:02 +0000
Message-ID: <171597.c1118904299@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597#issuecomment-1118904299
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of the new failures seem to be timeouts (hitting Hydra's 2hr limit!), meaning that we should probably look for a root cause before the next mass rebuild.
