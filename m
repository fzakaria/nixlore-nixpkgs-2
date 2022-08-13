From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial-builders.nix: Add input argument `passthru` to makeSetupHook
Date: Sat, 13 Aug 2022 08:34:31 +0000
Message-ID: <186323.c1214010201@nixpkgs.nixlore.dev>
In-Reply-To: <186323@nixpkgs.nixlore.dev>
References: <186323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186323#issuecomment-1214010201
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found the problem.

@ofborg build postgresqlTestHook postgresqlTestHook.passthru.tests firefox-esr gnome3.zenity
