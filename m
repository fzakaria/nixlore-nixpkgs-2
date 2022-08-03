From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] mangohud: 0.6.5 -> 0.6.7-1
Date: Wed, 03 Aug 2022 12:53:00 +0000
Message-ID: <174822.c1203911036@nixpkgs.nixlore.dev>
In-Reply-To: <174822@nixpkgs.nixlore.dev>
References: <174822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174822#issuecomment-1203911036
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooh, sorry! I didn't fully understand the problem because I couldn't reproduce it, but I realized I was only testing native Vulkan games & DXVK games through Lutris, and I didn't realize that dynamically linking `spdlog` was the root cause.

Do you think we should revert the backport then? We could also workaround this for now by statically linking it.
