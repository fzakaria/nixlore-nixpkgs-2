From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Mon, 31 May 2021 16:11:32 +0000
Message-ID: <124961.c851580685@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851580685
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change do require further consideration, I'm closing this for now. However being able to use a string rather than a path in `importCargoLock` can open up more possibilities, without much drawbacks, I still see it worth trying.
