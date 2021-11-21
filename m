From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: broken adwaita-dark for Qt apps
Date: Sun, 21 Nov 2021 04:18:28 +0000
Message-ID: <146837.c974753010@nixpkgs.nixlore.dev>
In-Reply-To: <146837@nixpkgs.nixlore.dev>
References: <146837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146837#issuecomment-974753010
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure the nheko package uses the same Qt (qtbase) derivation as your system (adwaita-qt). It will not be compatible otherwise.
