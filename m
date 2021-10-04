From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.5 -> 1.5.7; containerd_1_4: 1.4.9 -> 1.4.11
Date: Mon, 04 Oct 2021 16:55:03 +0000
Message-ID: <140501.r770545765@nixpkgs.nixlore.dev>
In-Reply-To: <140501@nixpkgs.nixlore.dev>
References: <140501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140501#pullrequestreview-770545765
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1:

Nothing actually uses `containerd_1_4` directly (the docker derivation overrides it to use the exact version it released with), but I assume there will be a new docker release soon enough, so I'm ok with leaving that alone.

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
