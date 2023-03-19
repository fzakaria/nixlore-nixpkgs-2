From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.8.13 -> 0.8.19
Date: Sun, 19 Mar 2023 14:26:26 +0000
Message-ID: <219240.c1475276231@nixpkgs.nixlore.dev>
In-Reply-To: <219240@nixpkgs.nixlore.dev>
References: <219240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219240#issuecomment-1475276231
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I need to tweak the python3 in `nativeCheckInputs` to add some python packages so `solc.passthru.tests` will work, when `solc` without tests does work already. Will run the tests...
