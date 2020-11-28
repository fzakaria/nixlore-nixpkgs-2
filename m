From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchhg just started failed with SSL errors?
Date: Sat, 28 Nov 2020 19:10:15 +0000
Message-ID: <105202.c735278209@nixpkgs.nixlore.dev>
In-Reply-To: <105202@nixpkgs.nixlore.dev>
References: <105202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105202#issuecomment-735278209
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CLI failure was in a pure nix-shell, but again, that was working fine a couple of weeks ago. Also, the failure I'm getting locally doesn't involve a `nix-shell`. (I even blocked direnv to make sure)
