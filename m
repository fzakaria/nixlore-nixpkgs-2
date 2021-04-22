From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Firefox libs to beginning of LD_LIBRARY_PATH
Date: Thu, 22 Apr 2021 00:21:40 +0000
Message-ID: <119434.c824448278@nixpkgs.nixlore.dev>
In-Reply-To: <119434@nixpkgs.nixlore.dev>
References: <119434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119434#issuecomment-824448278
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you by chance using `firefox-esr`? This would be the only firefox using a different nss version (`nss_3_53`) than Discord.

In general your change looks fine, I could however not reproduce your issue with `firefox-wayland` (88.0).
