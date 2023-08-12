From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genpass: 0.5.1 -> 0.5.14
Date: Sat, 12 Aug 2023 05:33:29 +0000
Message-ID: <248619.c1675714441@nixpkgs.nixlore.dev>
In-Reply-To: <248619@nixpkgs.nixlore.dev>
References: <248619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248619#issuecomment-1675714441
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya, `genpass` author here :) 
Glad you're using my pet project !

* upstream has indeed moved as part of my journey to selfhost all of my services, haven't got to updating nixos package yet
* there's no new features or bugfixes in the new versions, it's mostly dependency updates and such plus some experiments that I don't feel constitute a stable release (hence it's still not 1.0)
* I did not update nixos version of genpass, as I wanted to finish making some changes, like
  * stabilise the CI to make sure all versions in nixos build and work as expected
  * there were some changes to the cli flags and I am debating if I like them or not

So kinda torn here, on one hand don't want to discourage contributions, on the other hand don't want to push half-baked software into nixos :)
