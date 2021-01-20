From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 87.0.4280.141 -> 88.0.4324.96
Date: Wed, 20 Jan 2021 16:10:35 +0000
Message-ID: <110010.c763741162@nixpkgs.nixlore.dev>
In-Reply-To: <110010@nixpkgs.nixlore.dev>
References: <110010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110010#issuecomment-763741162
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so the NixOS VM test for Chromium was definitely no fun to read/debug (also because running the tests interactively via `driverInteractive` apparently doesn't work due to the defined Python functions and I had some other issues while transferring `chromiumBeta` from my headless builder to my test PC). I've pushed a fix for `nixosTests.chromium` (8a7a8442c172bf419853b3d40e245fbc9bf69759 - interesting that we never ran into this before btw) but I'll likely refactor the test before I revert 2dbd08dcbd5fa78d6716aa1fbdfb04be175e4162.

@danielfullmer as always, thanks a lot for your testing!
