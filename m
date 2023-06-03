From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE SDDM wrongly shows `nixbld` users after installing nix
Date: Sat, 03 Jun 2023 08:09:57 +0000
Message-ID: <235546.c1574769609@nixpkgs.nixlore.dev>
In-Reply-To: <235546@nixpkgs.nixlore.dev>
References: <235546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235546#issuecomment-1574769609
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am honestly not sure what nix should do here. Checking for all possible Login Managers seems a bit like a over reaction. The manual points out in which area the uids are (https://nixos.org/manual/nix/stable/installation/installing-binary.html#multi-user-installation). The only idea I have is to add a extra point that a user should check their login manager configuration to not show this area.
