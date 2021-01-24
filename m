From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.gradient: build fix
Date: Sun, 24 Jan 2021 02:46:51 +0000
Message-ID: <110565.c766280741@nixpkgs.nixlore.dev>
In-Reply-To: <110565@nixpkgs.nixlore.dev>
References: <110565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110565#issuecomment-766280741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any other reason to remove it?

every package is a small maintenance burden. I would just leave a comment near pname stating that it's no longer strictly needed, and can be safely removed.

If it can be maintained through nixpkgs-update (the bot), then I'm fine with keeping it around.
