From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-16
Date: Sun, 21 Aug 2022 19:09:32 +0000
Message-ID: <186941.c1221603829@nixpkgs.nixlore.dev>
In-Reply-To: <186941@nixpkgs.nixlore.dev>
References: <186941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186941#issuecomment-1221603829
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gnome-books` [broke](https://hydra.nixos.org/build/188046577) after meson update, similarly to https://gitlab.gnome.org/Archive/gnome-books/-/merge_requests/62 – but now the upstream project seems officially dead/archived. @jtojnar: so we remove the package from nixpkgs?

I would be inclined to patch it for now and opening a separate issue or pr for removal. (Or leaving a comment / warning about deprecation in the package)
