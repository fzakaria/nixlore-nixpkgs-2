From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Thu, 15 Sep 2022 16:31:19 +0000
Message-ID: <140860.c1248342243@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-1248342243
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you use some desktop environment? Trash usually requires `services.gvfs.enable = true;` NixOS option.

If I don't use a DE but a WM with no file explorer (e.g. nautilius) do I still need gvfs to run gio trash?
