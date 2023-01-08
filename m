From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sun, 08 Jan 2023 13:38:48 +0000
Message-ID: <208964.c1374838485@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#issuecomment-1374838485
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I upgraded dependencies so that the esbuild is compatible with the one in nixpkgs but now it fails because svelte wants vite v3.2.0 but I specified v4.0.4. v4.0.4 works though with `npm install --force`. v4.0.4 has the newer esbuild version. I set `--force` in the `npmFlags` but it still doesn't work…
