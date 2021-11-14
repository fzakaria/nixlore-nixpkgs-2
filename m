From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame: fix source hash on HFS+ filesystems
Date: Sun, 14 Nov 2021 21:55:54 +0000
Message-ID: <145986.c968370872@nixpkgs.nixlore.dev>
In-Reply-To: <145986@nixpkgs.nixlore.dev>
References: <145986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145986#issuecomment-968370872
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angustrau I just use TOFU, i.e. set the hash to `lib.fakeHash` (or randomly change it a bit) then copy the correct hash from the error message complaining that the hash was invalid.
