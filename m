From: "levigross" <levigross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Remmina fails to connect RDP over TLS
Date: Mon, 28 Aug 2023 13:52:35 +0000
Message-ID: <203976.c1695741577@nixpkgs.nixlore.dev>
In-Reply-To: <203976@nixpkgs.nixlore.dev>
References: <203976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203976#issuecomment-1695741577
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been resolved by setting `SSL_CERT_DIR` in the remmina wrapper https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/remote/remmina/default.nix#L70
