From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: build with yarn2nix
Date: Thu, 09 Sep 2021 00:15:55 +0000
Message-ID: <136794.c915658708@nixpkgs.nixlore.dev>
In-Reply-To: <136794@nixpkgs.nixlore.dev>
References: <136794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136794#issuecomment-915658708
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One mitigating factor here, is that the next time the update to node packages is run, there should be less generated node-code. potentially 3500 lines less (whatever yarn.nix's size is).
One question that came yesterday, is how much the node-packages really share in common. How many lines of generated code would it add to separate all the node-packages into their own things. Somebody's answer with a quick regex check was that the amoun of shared dependency is like 2%.

I understand the pain though, we have to figure out something to do about this generated code problem.
