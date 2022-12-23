From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk: backport fix for correctly render cursors
Date: Fri, 23 Dec 2022 15:41:44 +0000
Message-ID: <207113.c1364053716@nixpkgs.nixlore.dev>
In-Reply-To: <207113@nixpkgs.nixlore.dev>
References: <207113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207113#issuecomment-1364053716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should still be able to install the icon theme to a path under `XDG_DATA_DIRS` (e.g. using `environment.systemPackages`, home-manager or `nix-env`).
