From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove fod usage
Date: Mon, 20 Mar 2023 15:31:28 +0000
Message-ID: <222187.c1476451680@nixpkgs.nixlore.dev>
In-Reply-To: <222187@nixpkgs.nixlore.dev>
References: <222187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222187#issuecomment-1476451680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With overlays you mean people overriding the derivation also needing to update the hash? That's a valid UX concern.

We observed that today on the matrix channel and I took this as an opportunity to remove it.

> I don't have an opinion either way since overriding linux-firmware shouldn't be necessary as one can simply add new firmware packages to `hardware.firmware`.

I could see recommending that to someone on stable who needs newer firmware for a new laptop and would be very confused why it would not work.
