From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild build" does not leave a result link when building flakes' system configs
Date: Sun, 30 May 2021 18:40:01 +0000
Message-ID: <124987.c851042895@nixpkgs.nixlore.dev>
In-Reply-To: <124987@nixpkgs.nixlore.dev>
References: <124987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124987#issuecomment-851042895
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it seems from [this manual](https://github.com/NixOS/nix/blob/7c90552879da4d1df99b50c85e94201981e60123/src/nix/build.md#examples) that you can use `nix build` with a clever path construction... I'll use that to work around the issue.
