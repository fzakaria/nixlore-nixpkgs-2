From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: add `package` Option
Date: Thu, 11 May 2023 17:52:04 +0000
Message-ID: <231096.c1544436980@nixpkgs.nixlore.dev>
In-Reply-To: <231096@nixpkgs.nixlore.dev>
References: <231096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231096#issuecomment-1544436980
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But there are some community projects, like https://noogle.dev/ and https://teu5us.github.io/nix-lib.html#lib.meta.getexe, that parse those comments for the time being :)
Probably won't change any time soon.

:exploding_head: Ok, this is pretty helpful. Thanks!

> Nixpkgs ofborg/hydra CI or your own?

hydra CI and my own test once before committing the first time, as I got confused about why my change would break the package and then took a look at: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.vector.test1.x86_64-linux which showed me that it had issues on master. But it seems to be the one you just "fixed" :) 

> You can also trigger ofborg yourself.

Ok, let's see:

@ofborg test vector


Thanks for all the help!
