From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Mon, 31 May 2021 15:52:06 +0000
Message-ID: <124961.c851571784@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851571784
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we put aside the connections to rust packages in nixpkgs and merge this?

We require proper reviews of changes in nixpkgs and questions/concerns should be addressed. If we extend an API and have to change it later, we break things for a lot of downstream users. API changes should not be taken lightly and should be well thought-out.
