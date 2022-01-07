From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguard-dnsproxy: init
Date: Fri, 07 Jan 2022 19:05:04 +0000
Message-ID: <153799.c1007661648@nixpkgs.nixlore.dev>
In-Reply-To: <153799@nixpkgs.nixlore.dev>
References: <153799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153799#issuecomment-1007661648
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think maintaining `adguard-home` gives any extra insight, but it looks good and I can confirm it works for me in a VM. I do wonder if just `dnsproxy` could be a better name - it appears to be the official name of the project, doesn't conflict with anything, and "adguard" to me implies some sort of adblocking functionality which this does not provide.
