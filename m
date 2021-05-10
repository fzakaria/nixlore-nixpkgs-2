From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goss: init at 0.3.16
Date: Mon, 10 May 2021 14:32:03 +0000
Message-ID: <121497.c836773367@nixpkgs.nixlore.dev>
In-Reply-To: <121497@nixpkgs.nixlore.dev>
References: <121497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121497#issuecomment-836773367
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `CGO_ENABLED=0` env var was not present, which resulted in a dynamically-linked binary. I added it, so now the build should match the [release script](https://github.com/aelsabbahy/goss/blob/master/release-build.sh) used in goss repository.
I also added the `changelog` meta attribute you had suggested, I had forgotten it :sweat_smile:.

Result of `nixpkgs-review pr 121497` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- goss
