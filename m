From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system fonts
Date: Thu, 01 Dec 2022 14:40:04 +0000
Message-ID: <180433.c1333866411@nixpkgs.nixlore.dev>
In-Reply-To: <180433@nixpkgs.nixlore.dev>
References: <180433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180433#issuecomment-1333866411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will require rebuilding flatpak for everyone using `fontsDir` and I am not sure it will work when flatpak is used through `libflatpak` (e.g. in GNOME Software).
