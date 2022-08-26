From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs#cemu fails building
Date: Fri, 26 Aug 2022 06:45:34 +0000
Message-ID: <188193.c1228118228@nixpkgs.nixlore.dev>
In-Reply-To: <188193@nixpkgs.nixlore.dev>
References: <188193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188193#issuecomment-1228118228
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to use the opportunity and rename it to `cemu-ti` along the way (to deconflict with https://github.com/cemu-project/Cemu which could be `cemu-wiiu`)? It seems to me that nobody is currently relying on this to work for their nix configurations since it stopped properly building 4 months ago (I don't even think it builds in 22.05?).
