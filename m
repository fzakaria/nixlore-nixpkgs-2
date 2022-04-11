From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: sanitize generated environment variable name
Date: Mon, 11 Apr 2022 07:53:58 +0000
Message-ID: <168030.c1094669424@nixpkgs.nixlore.dev>
In-Reply-To: <168030@nixpkgs.nixlore.dev>
References: <168030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168030#issuecomment-1094669424
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samhug, thanks for the fix, sorry for the bug I've caused! The fix LGTM.

@roberth, you were right regarding the `-` dash problem. It appears in the direct usage of qemu-vm.nix and not through
the testing infrastructure I've used.
