From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSUserEnv to avoid crashing
Date: Tue, 25 Aug 2020 10:36:19 +0000
Message-ID: <96246.c679945660@nixpkgs.nixlore.dev>
In-Reply-To: <96246@nixpkgs.nixlore.dev>
References: <96246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96246#issuecomment-679945660
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer are you sure this solves the root cause, and not a second crash? The error message is "Cannot **upload crash dump**: cannot exec /usr/bin/wget"!

The crash I am aware of is #96063, which would be resolved by #93453
