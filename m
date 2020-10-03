From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wally-cli: bump to 2.0.0
Date: Sat, 03 Oct 2020 08:41:55 +0000
Message-ID: <99405.r501530921@nixpkgs.nixlore.dev>
In-Reply-To: <99405@nixpkgs.nixlore.dev>
References: <99405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99405#pullrequestreview-501530921
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overall I approve these changes. From looking at hydra it didn't seem to build on darwin before either. So it wouldn't regress by starting to not build on darwin.

One might want to add `platforms = platforms.linux;` to the meta to make darwin an unsupported platform instead of just having failures.

Reviewed-by: etu <etu@users.noreply.github.com>
