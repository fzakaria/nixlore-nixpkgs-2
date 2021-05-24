From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: enable pie
Date: Mon, 24 May 2021 11:18:44 +0000
Message-ID: <124189.c846974549@nixpkgs.nixlore.dev>
In-Reply-To: <124189@nixpkgs.nixlore.dev>
References: <124189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124189#issuecomment-846974549
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this will complain about relocations
> @GrahamcOfBorg build pkgsCross.armv7l-hf-multiplatform.redis

ARM should be perfectly capable of position independent code. Otherwise many exploits would not work.
