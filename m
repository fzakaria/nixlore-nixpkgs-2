From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pkgsMusl.systemd: fix build for 250.4
Date: Fri, 25 Mar 2022 13:39:54 +0000
Message-ID: <165755.c1079039147@nixpkgs.nixlore.dev>
In-Reply-To: <165755@nixpkgs.nixlore.dev>
References: <165755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165755#issuecomment-1079039147
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the same branch, `nix-build -A systemd` does succeed, so it might be something in the `systemdMinimalWithMusl` that `cryptsetup` is built with…
