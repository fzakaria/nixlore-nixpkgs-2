From: "RobbieGM" <RobbieGM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: init at 5.0
Date: Mon, 10 Jul 2023 22:08:16 +0000
Message-ID: <240537.c1629796911@nixpkgs.nixlore.dev>
In-Reply-To: <240537@nixpkgs.nixlore.dev>
References: <240537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240537#issuecomment-1629796911
X-GitHub-Login: RobbieGM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The creator of yabridge suggested it might be an issue with the version of nixpkgs where Bitwig is compiled from (your fork) being behind the one where yabridge is from (very recently updated from nixpkgs-unstable). So this problem might go away when you merge. But also, after fiddling around randomly with some packages, stuff started working again, albeit with the same error messages harmlessly in the background.
