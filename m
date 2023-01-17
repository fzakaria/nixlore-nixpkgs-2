From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.0.1 -> 4.0.2
Date: Tue, 17 Jan 2023 16:34:55 +0000
Message-ID: <210742.c1385700205@nixpkgs.nixlore.dev>
In-Reply-To: <210742@nixpkgs.nixlore.dev>
References: <210742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210742#issuecomment-1385700205
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after fixing that, x86_64-darwin is still broken: https://hydra.nixos.org/job/nixpkgs/trunk/wireshark.x86_64-darwin

EDIT: but it's weird that it seems OK in the 22.11 backport, according to OfBorg.
