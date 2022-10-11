From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Tue, 11 Oct 2022 17:48:09 +0000
Message-ID: <124963.c1275060397@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1275060397
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe instead packaging something like [Epic Asset Manager](https://github.com/AchetaGames/Epic-Asset-Manager) would be better. I heard the dev mention that with the new binary releases, they were planning on implementing direct downloads and version management in the app

Please note that, at the moment, Epic doesn't include Quixel Bridge in the precompiled binaries which EAM also uses, so it is still pretty important to get it compiling with nix.
