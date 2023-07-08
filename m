From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules-7.0.6-6.3.3
Date: Sat, 08 Jul 2023 22:05:17 +0000
Message-ID: <232959.c1627527854@nixpkgs.nixlore.dev>
In-Reply-To: <232959@nixpkgs.nixlore.dev>
References: <232959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232959#issuecomment-1627527854
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cowboyliao It looks like you are using flakes, to update your system pass `--recreate-lock-file` to nixos-rebuild.
