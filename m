From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Steam] Dota fails to launch after Jan 31 update
Date: Tue, 01 Feb 2022 23:46:54 +0000
Message-ID: <157614.c1027399718@nixpkgs.nixlore.dev>
In-Reply-To: <157614@nixpkgs.nixlore.dev>
References: <157614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157614#issuecomment-1027399718
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comment from [TTimo was enlightening](https://github.com/ValveSoftware/Dota-2/issues/2018#issuecomment-1027329596). After disabling Steam Play in steam settings, dota works fine on nixos's steam just as it did in the steam flatpak. However, it seems by disabling Steam Play, dota runs using an old runtime which will be soon deprecated.
