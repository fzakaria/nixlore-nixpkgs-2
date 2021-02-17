From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MEGAsync - Segmentation fault
Date: Wed, 17 Feb 2021 05:49:45 +0000
Message-ID: <112572.c780317989@nixpkgs.nixlore.dev>
In-Reply-To: <112572@nixpkgs.nixlore.dev>
References: <112572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112572#issuecomment-780317989
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for me. Reported upstream: https://github.com/meganz/MEGAsync/issues/542

Bumping the version to [4.3.9.0](https://github.com/meganz/MEGAsync/releases/tag/v4.3.9.0_Win) does not help.

It is still usable for me on 20.09 stable with this overlay: https://github.com/michojel/NixOS/blob/2700f6982e49c622eef3a26c93f9c1dae7b8fd21/overlays/megasync.nix
