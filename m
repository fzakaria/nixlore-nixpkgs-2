From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pine64: init
Date: Mon, 23 May 2022 18:21:56 +0000
Message-ID: <173819.r982190586@nixpkgs.nixlore.dev>
In-Reply-To: <173819@nixpkgs.nixlore.dev>
References: <173819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173819#pullrequestreview-982190586
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I only said it in the aarch64 matrix room, but I don't like the idea of adding *any* vendor kernel. If it were me, I'd remove the raspberry pi kernels, *and* the few weird speciality linux forks that we have accrued over time.

They are a maintenance burden that should be better served by external repositories. I don't necessarily mean Mobile NixOS, thinking about `linux_rpi*`, they could go in `nixos-hardware`.

Though that's, like, my opinion.
