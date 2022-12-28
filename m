From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: backport a few fixes
Date: Wed, 28 Dec 2022 19:50:08 +0000
Message-ID: <207974.c1366881611@nixpkgs.nixlore.dev>
In-Reply-To: <207974@nixpkgs.nixlore.dev>
References: <207974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207974#issuecomment-1366881611
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audio wasn't working for me with PipeWire on nixos-22.11. I backported this PR locally, rebuilt the system, and restarted the various pipewire and wireplumber services. Audio is now working again.

I would be in favor of backporting this PR to 22.11 if there isn't anyway an upstream release soon.
