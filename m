From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: 2.14.0 -> 2.15.0
Date: Mon, 20 Mar 2023 15:59:48 +0000
Message-ID: <221944.c1476504269@nixpkgs.nixlore.dev>
In-Reply-To: <221944@nixpkgs.nixlore.dev>
References: <221944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221944#issuecomment-1476504269
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script doesn't update the `hash` for `fetchFromGitHub` causing the build to successfully use the old version of CRC without any errors.  The cherry on top is that you will only find out the binary is broken when you go to download the CRC bundle to create a VM.

See <https://github.com/NixOS/nixpkgs/pull/222219> for an updated version of this PR.
