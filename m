From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.async-upnp-client: 0.16.0 -> 0.16.1; python3Packages.clldutils: 3.7.0 -> 3.8.0; + deepmerge, sacn
Date: Fri, 23 Apr 2021 00:57:05 +0000
Message-ID: <120280.c825309017@nixpkgs.nixlore.dev>
In-Reply-To: <120280@nixpkgs.nixlore.dev>
References: <120280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120280#issuecomment-825309017
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure what is wrong with that test, but at least it fails consistently.

https://github.com/agronholm/anyio/blob/3.0.0/tests/test_from_thread.py#L42-L56

https://github.com/agronholm/anyio/issues/265

Can't repro on my rpi4.
