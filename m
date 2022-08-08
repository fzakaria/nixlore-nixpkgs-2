From: "aither64" <aither64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LoadCredential doesn't result in a credential file being created
Date: Mon, 08 Aug 2022 19:07:37 +0000
Message-ID: <157449.c1208501368@nixpkgs.nixlore.dev>
In-Reply-To: <157449@nixpkgs.nixlore.dev>
References: <157449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157449#issuecomment-1208501368
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking for vpsFree.cz as mentioned by @Pacman99 , we have resolved this in February by mounting `/run` with the `shared` flag, which wasn't the default in our environment, but it seems to be the default elsewhere. A simple workaround to get LoadCredential working in our case was to run `mount --make-rshared /run`.
