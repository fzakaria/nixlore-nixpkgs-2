From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: reload instead of restarting
Date: Wed, 02 Nov 2022 12:13:19 +0000
Message-ID: <194811.c1300250878@nixpkgs.nixlore.dev>
In-Reply-To: <194811@nixpkgs.nixlore.dev>
References: <194811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194811#issuecomment-1300250878
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I did not. I wonder if `reload; reconfigure` would do it, but that would require changing `ExecReload`.
