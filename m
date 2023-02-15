From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Wed, 15 Feb 2023 12:16:10 +0000
Message-ID: <215482.c1431278897@nixpkgs.nixlore.dev>
In-Reply-To: <215482@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#issuecomment-1431278897
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not doubting it, but... 

Initial comparison was between static and dynamic. (Trading hard coding for better performance.)

I was going for static but as everyone seemed happy to go with dynamic.
And it's convenient... so went dynamic. (We basically trowed performance under the bus here.)

> could somebody explain to me how 4 iterations over a directory is more expensive that 80000 over an attrset?

I don't have a great answer.

We can always change that when a wiser comes up with a better answer.
