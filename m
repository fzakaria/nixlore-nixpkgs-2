From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Fri, 11 Sep 2020 03:30:48 +0000
Message-ID: <97682.c690852370@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-690852370
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better solution might be to copy into one's NixOS configuration what `security.chromiumSuidSandbox` does ([which isn't much](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/chromium-suid-sandbox.nix)), for each of the failing programs, although I have not tested that myself (I don't use any of these programs but Chromium).
