From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: 4.0-beta16 -> 4.0-rc1 & use `hash =` instead of `sha256 =`
Date: Fri, 10 Feb 2023 19:29:14 +0000
Message-ID: <215379.c1426244691@nixpkgs.nixlore.dev>
In-Reply-To: <215379@nixpkgs.nixlore.dev>
References: <215379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215379#issuecomment-1426244691
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you’re using the sha256 attribute, you don’t need to prefix the hash with sha256-.

That is unnecessary, please remove that change. just keep using the hash nix gives and optionally change `sha256 =` to `hash =`.
