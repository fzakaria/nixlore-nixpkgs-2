From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.johnnycanencrypt: 0.6.0 -> 0.11.0
Date: Sun, 20 Nov 2022 16:47:42 +0000
Message-ID: <202011.c1321180598@nixpkgs.nixlore.dev>
In-Reply-To: <202011@nixpkgs.nixlore.dev>
References: <202011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202011#issuecomment-1321180598
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you conditionally omit the `pcsclite` dependency this builds fine on macos 10.15 and you can remove the `broken` marker for that. Not everyone needs smartcard support.
