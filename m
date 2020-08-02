From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome builtin screenshot tries to write a file with null filename
Date: Sun, 02 Aug 2020 00:23:43 +0000
Message-ID: <94130.c667604506@nixpkgs.nixlore.dev>
In-Reply-To: <94130@nixpkgs.nixlore.dev>
References: <94130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94130#issuecomment-667604506
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that /org/gnome/gnome-screenshot last-save-directory key is null in dconf? I tried on unstable and it seems to work. I should probably try updating to last though.
