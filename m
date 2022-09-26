From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hw-probe: fix for aarch64
Date: Mon, 26 Sep 2022 01:47:03 +0000
Message-ID: <192276.r1119500807@nixpkgs.nixlore.dev>
In-Reply-To: <192276@nixpkgs.nixlore.dev>
References: <192276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192276#pullrequestreview-1119500807
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good from my side.

I tested by running `sudo nix run github:Luflosi/nixpkgs/fix-hw-probe-aarch64#hw-probe -- -all` and also confirmed that cpuid logs are still present on x86_64

Reviewed-by: rehno-lindeque <rehno-lindeque@users.noreply.github.com>
