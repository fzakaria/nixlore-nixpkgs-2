From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/serial/by-id missing
Date: Sun, 26 Mar 2023 22:50:16 +0000
Message-ID: <223258.c1484248941@nixpkgs.nixlore.dev>
In-Reply-To: <223258@nixpkgs.nixlore.dev>
References: <223258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223258#issuecomment-1484248941
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce it with mine.

> A symlink to /dev/serial/by-id, which allows for stable access to the same device regardless of insertion order.

I might have misunderstood you here, but the expected behavior is `/dev/serial/by-id/<id>` pointing to `../../ttyUSB0` or whatever.
Essentially `ln -s /dev/serial/by-id/<id> ../../ttyUSB0`
Not the other way around.

Also, consider updating to 22.11, as 22.05 is EOL.
