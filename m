From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: switch from 14.x to 16.x to keep up with the lts release
Date: Thu, 30 Dec 2021 21:17:11 +0000
Message-ID: <142915.c1003183992@nixpkgs.nixlore.dev>
In-Reply-To: <142915@nixpkgs.nixlore.dev>
References: <142915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142915#issuecomment-1003183992
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We indeed missed elmPackages 

don't worry about that. It's intentionally designed in a way it doesn't block work on other parts of nixpkgs. I'm happy to take care of it. That's being said I think there might be other packages which rely on expressions produced by node2nix using `nodejs` argument which might need updating. It's not just nodePackages (which are btw independent of what is defined as nodejs in nixpkgs so I think they don't even use node 16 but I might be mistaken) - there can be applications using node2nix for packaging and using nodejs argument.

Anyway I think we can deal with all the potential issues if there are any.
