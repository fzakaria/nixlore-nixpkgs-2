From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: 0.1.2.1 -> 0.1.3
Date: Thu, 29 Apr 2021 15:57:38 +0000
Message-ID: <119615.c829361187@nixpkgs.nixlore.dev>
In-Reply-To: <119615@nixpkgs.nixlore.dev>
References: <119615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119615#issuecomment-829361187
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave up trying to bisect this - there was some other issues which made this pretty much impossible to bisect.

It might be related to the `WAYLAND_DISPLAY` changes - see https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-819766445 for context.
