From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Tue, 11 Jan 2022 12:09:12 +0000
Message-ID: <136537.c1009903194@nixpkgs.nixlore.dev>
In-Reply-To: <136537@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#issuecomment-1009903194
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.calls.enable` should probably enable `programs.dconf.enable` by default, or error or at least warn if it isn't set.
