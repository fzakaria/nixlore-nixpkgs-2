From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Sun, 29 May 2022 21:14:37 +0000
Message-ID: <174691.c1140525695@nixpkgs.nixlore.dev>
In-Reply-To: <174691@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#issuecomment-1140525695
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this possible to do with a single parameter? This looks like it may cause issues in the future due to the increased complexity.

I like doing this in general.
