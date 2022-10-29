From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: 3.6.5 -> 4.0.1
Date: Sat, 29 Oct 2022 18:04:16 +0000
Message-ID: <198120.c1295921152@nixpkgs.nixlore.dev>
In-Reply-To: <198120@nixpkgs.nixlore.dev>
References: <198120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198120#issuecomment-1295921152
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador I'm not sure, especially since I don't know when it might get merged.

Personally, I would really like to see Wireshark 4 in nixpkgs and have considered adding a patch to the pyshark derivation, at least until the fix got upstream.
There is only one nix package that depends on pyshark, namely credslayer. But as pyshark seems to be used a bunch, I would like to keep a working build in nixpkgs.
