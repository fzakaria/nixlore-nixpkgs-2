From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Sun, 21 May 2023 21:48:24 +0000
Message-ID: <229201.c1556300423@nixpkgs.nixlore.dev>
In-Reply-To: <229201@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#issuecomment-1556300423
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so:

This won't land in 23.05.
You should probably `mkRemovedOptionModule` those `services.plausible.adminUser.*` options.
And then try to fix the test. Either add a quite involved register using `curl`. Or, alternatively, just remove that section from the test altogether, as it only exists to test the by then no longer existent option.
23.05 will stay on 1.4.4.

If you need help with any of that, feel free to ping me.
