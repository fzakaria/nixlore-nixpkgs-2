From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gettext: 0.21 -> 0.21.1"
Date: Thu, 01 Jun 2023 16:29:10 +0000
Message-ID: <235398.c1572366564@nixpkgs.nixlore.dev>
In-Reply-To: <235398@nixpkgs.nixlore.dev>
References: <235398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235398#issuecomment-1572366564
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we revert until the hash stabilizes, I can open a PR to patch what was causing problems for the Darwin stdenv update. I was trying to be proactive before landing the actual bump, but blocking staging is no good.
