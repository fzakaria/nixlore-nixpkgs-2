From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EXPERIMENTAL: replace bash with oil
Date: Sat, 28 Nov 2020 15:30:57 +0000
Message-ID: <105233.c735245000@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233#issuecomment-735245000
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like oil doesn't support all of the bash startup flags. `--norc`, `--noprofile` and `--rcfile` seem to be quite important for interactive shells.
