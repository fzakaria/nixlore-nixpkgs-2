From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: mention sorting attribute names
Date: Thu, 03 Sep 2020 15:10:22 +0000
Message-ID: <96877.c686558974@nixpkgs.nixlore.dev>
In-Reply-To: <96877@nixpkgs.nixlore.dev>
References: <96877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96877#issuecomment-686558974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any practical reason behind this?

From the perspective of the nix-cli? no
From the perspective of a human? yes. 
There's now just one location that "it should be located". Previously I would look at several locations to see which one was "most appropriate", now I can just type the package name until I find no results, and delete a character to find the package which contains the most similar prefix characters

> We should probably enforce some sort of pre commit hook to make sure it's sorted? 

This may be hard since we would have to "sort on paragraphs, while filtering out comments". It's likely to be do-able, but some of the expressions when I was initially sorting them were hard to handle.

I also thought of including this my `nix-template` cli tool https://github.com/jonringer/nix-template/issues/5
