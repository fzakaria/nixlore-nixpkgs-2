From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: 0.38.4 -> 0.42.2
Date: Tue, 08 Nov 2022 07:12:57 +0000
Message-ID: <199675.c1306734989@nixpkgs.nixlore.dev>
In-Reply-To: <199675@nixpkgs.nixlore.dev>
References: <199675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199675#issuecomment-1306734989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it broke on `aarch64-darwin`, apparently with some assembler incompatibility: https://hydra.nixos.org/build/197830077
