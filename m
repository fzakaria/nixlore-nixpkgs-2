From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go1_16: 1.16.3 -> 1.16.4, go1_15: 1.15.11 -> 1.15.12
Date: Fri, 07 May 2021 08:52:11 +0000
Message-ID: <121951.c834184817@nixpkgs.nixlore.dev>
In-Reply-To: <121951@nixpkgs.nixlore.dev>
References: <121951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121951#issuecomment-834184817
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming prometheus has a flaky test - it succeeded with a `nix-build -A prometheus` on the same machine when building in isolation.

influxdb2 was already broken for a while.

ssm-agent upstream builds on go 1.15, but in nixpkgs we force it onto go 1.16. Out of scope of this PR, but someone probably wants to spend some time on seeing if it actually works on 1.16 at all.
