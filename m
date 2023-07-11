From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Disable the XOAUTH2 support by default as it caused regressions
Date: Tue, 11 Jul 2023 05:28:02 +0000
Message-ID: <235959.c1630159392@nixpkgs.nixlore.dev>
In-Reply-To: <235959@nixpkgs.nixlore.dev>
References: <235959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235959#issuecomment-1630159392
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here what I have in my config that fixes this problem: https://github.com/kurnevsky/nixfiles/blob/cb80af913b0f9b06c3fc1b05c18cf0d5c3053da0/modules/overlays.nix#L20-L29

> I wonder whether ${cyrus_sasl}/lib/sasl2 exists on your system. It didn't exist on mine.

@wentasah probably you need to use `${cyrus_sasl.out}/lib/sasl2`
