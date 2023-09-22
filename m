From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 07:48:30 +0000
Message-ID: <256601.c1730963409@nixpkgs.nixlore.dev>
In-Reply-To: <256601@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#issuecomment-1730963409
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the recently implemented [RFC 0140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md) you could also place the package files in `pkgs/by-name/vp/vpp/package.nix` and `pkgs/by-name/qu/quicly/package.nix`, and then they are automatically added to the package set ;)
