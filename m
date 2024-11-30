From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: reload instead of restarting
Date: Sat, 30 Nov 2024 06:23:09 +0000
Message-ID: <194811.c2508852075@nixpkgs.nixlore.dev>
In-Reply-To: <194811@nixpkgs.nixlore.dev>
References: <194811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194811#issuecomment-2508852075
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing since the network service has since been refactored  to distinguish between units that need reload or restart respectively. Furthermore, #359724 should fix any remaining issues.
