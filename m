From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Tue, 31 Aug 2021 02:49:58 +0000
Message-ID: <136224.c908853693@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-908853693
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly after a few days of not working it just suddenly worked. I was commenting out one thing at a time to get it to build I commented out my `nix.extraOptions`, it built successfully. Then I re-added it and it still successfully built so I'm not really sure what happened.
