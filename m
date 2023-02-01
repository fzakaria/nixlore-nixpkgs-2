From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: data: convert to stdenvNoCC.mkDerivation
Date: Wed, 01 Feb 2023 02:32:26 +0000
Message-ID: <213765.c1411367851@nixpkgs.nixlore.dev>
In-Reply-To: <213765@nixpkgs.nixlore.dev>
References: <213765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213765#issuecomment-1411367851
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that depends on whether we care about storage usage in hydra or during builds, because it shouldn't affect closure size for fcitx and such.
