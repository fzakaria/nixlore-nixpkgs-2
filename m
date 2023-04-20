From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: don't start until network is online
Date: Thu, 20 Apr 2023 17:48:33 +0000
Message-ID: <227271.c1516719795@nixpkgs.nixlore.dev>
In-Reply-To: <227271@nixpkgs.nixlore.dev>
References: <227271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227271#issuecomment-1516719795
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, thanks for the info. Will close this and investigate further.

I see a large amount of journal spam from tailscale in early boot where it tries to reach out to its DERP servers before systemd-resolved is online, and thus cannot reach it. That's what I was trying to solve here.
