From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The sources of `nmigen` packages are a fork of the original nmigen by m-labs
Date: Mon, 10 Jan 2022 10:37:58 +0000
Message-ID: <140015.c1008740781@nixpkgs.nixlore.dev>
In-Reply-To: <140015@nixpkgs.nixlore.dev>
References: <140015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140015#issuecomment-1008740781
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sole reason that line is a part of `LICENSE.txt` is the presence of the `nmigen.compat` (now `amaranth.compat`) module, which is directly derived from Migen source code.
