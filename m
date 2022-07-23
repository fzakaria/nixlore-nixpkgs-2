From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Sat, 23 Jul 2022 15:42:34 +0000
Message-ID: <178873.c1193144688@nixpkgs.nixlore.dev>
In-Reply-To: <178873@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#issuecomment-1193144688
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    * nix copy --derivation /nix/store/sl7b3d4jyg6vvhd9jkyfp81h0gq0bxym-vm-test-run-seafile.drv --from /tmp/temp

This fails with:
```
error: path '/nix/store/sl7b3d4jyg6vvhd9jkyfp81h0gq0bxym-vm-test-run-seafile.drv' is not a valid store path
```

Can you maybe share the complete logs of your test run?
