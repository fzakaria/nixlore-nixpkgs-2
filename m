From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restore python dependency validation
Date: Thu, 24 Aug 2023 07:06:28 +0000
Message-ID: <250865.c1691124242@nixpkgs.nixlore.dev>
In-Reply-To: <250865@nixpkgs.nixlore.dev>
References: <250865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250865#issuecomment-1691124242
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That could be a more robust solution, however, as it is now, Hydra does not evaluate the tests attribute. We'd have to collect those attribute sets and merge them into some other attribute set Hydra would become aware of.
