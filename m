From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: enable cleanOnBoot by default
Date: Thu, 15 Jun 2023 18:15:31 +0000
Message-ID: <237759.c1593526180@nixpkgs.nixlore.dev>
In-Reply-To: <237759@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759#issuecomment-1593526180
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it a more sensible default though? To me, the sensible default is `/tmp` on `tmpfs` combined with moving Nix's build directory *out* of `/tmp` and into something that's on-disk (since many systems wouldn't tolerate the size of a nix build in a `tmpfs`).
