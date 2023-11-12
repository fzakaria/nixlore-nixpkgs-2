From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 5.5.2 -> 5.6.0
Date: Sun, 12 Nov 2023 22:06:29 +0000
Message-ID: <247094.c1807255551@nixpkgs.nixlore.dev>
In-Reply-To: <247094@nixpkgs.nixlore.dev>
References: <247094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247094#issuecomment-1807255551
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! Do you think you'll have some time to update this PR soon?

The upstream version is still 5.6.0, but it seems I'm getting a different hash (`7e5c54693d6aee6b6f1d6d49f48d4effd7281abd216d9ff601be2d55af12f7f5`) when I download what is currently at <https://downloads.ndi.tv/SDK/NDI_SDK_Linux/Install_NDI_SDK_v5_Linux.tar.gz>

Also it should be `nix-hash --flat --type sha256` since it needs the flat hash, not the (default) recursive hash
