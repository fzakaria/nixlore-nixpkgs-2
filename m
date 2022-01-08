From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.42 -> 0.3.43
Date: Sat, 08 Jan 2022 04:53:13 +0000
Message-ID: <153658.c1007885903@nixpkgs.nixlore.dev>
In-Reply-To: <153658@nixpkgs.nixlore.dev>
References: <153658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153658#issuecomment-1007885903
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed the helper to `mesonEnableFeature` to match the wireplumber PR, inlined the fontconfig workaround, removed `patchShebang` invocations for files that no longer exist.
