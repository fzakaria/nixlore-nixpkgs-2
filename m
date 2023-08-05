From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altserver-linux: cleanup and rename from alt-server / AltServer-Linux
Date: Sat, 05 Aug 2023 13:45:19 +0000
Message-ID: <247229.c1666510340@nixpkgs.nixlore.dev>
In-Reply-To: <247229@nixpkgs.nixlore.dev>
References: <247229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247229#issuecomment-1666510340
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Yea I can add an alias. FWIW it’s only been on master for 5 days, so maybe we can skip it? Is there a pkg equivalent to mkRenamedOption that will produce a warning?

@max-amb We could theoretically package AltServer for macOS, so I think we should avoid the potential conflict and confusion there.
