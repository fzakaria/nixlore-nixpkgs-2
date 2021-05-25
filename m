From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow Firefox telemetry
Date: Tue, 25 May 2021 02:20:57 +0000
Message-ID: <121826.c847480638@nixpkgs.nixlore.dev>
In-Reply-To: <121826@nixpkgs.nixlore.dev>
References: <121826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121826#issuecomment-847480638
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, so which takes priority if MOZ_REQUIRE_SIGNING=1, but policies.json tries to install a local unsigned extension? NixOS has native support for configuring Firefox policies, and it wouldn't surprise me if building extensions from source and applying them was a desired feature.
