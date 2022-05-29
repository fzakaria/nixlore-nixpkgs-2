From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Sun, 29 May 2022 22:58:54 +0000
Message-ID: <174691.c1140540119@nixpkgs.nixlore.dev>
In-Reply-To: <174691@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#issuecomment-1140540119
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In a moment I will submit another PR with an alternative implementation that might do a better job of addressing @Mindavi's concern.

https://github.com/NixOS/nixpkgs/pull/175372

I have verified that the top-level expressions are extensionally equivalent -- they `nix-instantiate` to the same derivation for both this PR and #175372.
