From: "georgefst" <georgefst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemctl --user` is broken in tests
Date: Wed, 01 Feb 2023 22:05:41 +0000
Message-ID: <183629.c1412800065@nixpkgs.nixlore.dev>
In-Reply-To: <183629@nixpkgs.nixlore.dev>
References: <183629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183629#issuecomment-1412800065
X-GitHub-Login: georgefst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if this could be a nixos option.

Agreed! Your workaround cleared the final hurdle for me to be able to stop running all my services as root, on a headless device where there are often no users logged in.

EDIT: On closer reading, some of my comments may be off-topic for this issue, and belong more on https://github.com/NixOS/nixpkgs/issues/3702.
