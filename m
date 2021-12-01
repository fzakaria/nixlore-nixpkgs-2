From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: improve example of renaming network interfaces
Date: Wed, 01 Dec 2021 01:28:14 +0000
Message-ID: <146967.r819719526@nixpkgs.nixlore.dev>
In-Reply-To: <146967@nixpkgs.nixlore.dev>
References: <146967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146967#pullrequestreview-819719526
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Uhm, I think that your example would still work as expected: udev reads the link files pretty early in the boot, so unless something in stage-1 is touching the interfaces, `MACAddress` is still the permanent one.

Anyway, you're right: `PermanentMACAddress` is actually what I wanted to use.
Thank you for spotting this.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
