From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Mon, 25 Mar 2024 10:44:00 +0000
Message-ID: <257904.c2017706366@nixpkgs.nixlore.dev>
In-Reply-To: <257904@nixpkgs.nixlore.dev>
References: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-2017706366
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that is the preferred solution

The solution that would bring back the old behavior would be removing the `lib.mkIf (!cfg.earlySetup)` from the last line in this quoted snippet: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-1986440683
