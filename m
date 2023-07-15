From: "hulr" <hulr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone-kingdoms: init at 0.5.0
Date: Sat, 15 Jul 2023 20:38:27 +0000
Message-ID: <240975.c1636882431@nixpkgs.nixlore.dev>
In-Reply-To: <240975@nixpkgs.nixlore.dev>
References: <240975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240975#issuecomment-1636882431
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your explanations.
I had a look at the source code and I don't think it makes sense to split up the assets to another expression file. The game itself and assets are tightly coupled.
To my understanding, quads are created in `object_quads.lua` based on images in `stronghold_assets_packed_v8-hd.dds` and those quads are then referenced throughout the game. 
See the following commit: https://gitlab.com/stone-kingdoms/stone-kingdoms/-/commit/8f483dc851788532e462c3b1cc34894153570054
