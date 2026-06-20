From: "mansaliacom" <mansaliacom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sat, 20 Jun 2026 07:38:13 +0000
Message-ID: <188086.c4756877303@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-4756877303
X-GitHub-Login: mansaliacom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't actually need this patch.
Ungoogled Chromium (tested 149.0.7827.53 with strace) doesn't even search that /usr/share path.
It looks in /run/current-system/sw/share/chromium/extensions, where you can easily put the json files via environment.systemPackages + environment.pathsToLink.
