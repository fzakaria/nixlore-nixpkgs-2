From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: Support cmdline variable from netboot.xyz
Date: Sun, 12 Dec 2021 03:29:07 +0000
Message-ID: <150360.c991828659@nixpkgs.nixlore.dev>
In-Reply-To: <150360@nixpkgs.nixlore.dev>
References: <150360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150360#issuecomment-991828659
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`${cmdline}` gets expanded by Nix, you need the the double single quotes prefix to escape it
