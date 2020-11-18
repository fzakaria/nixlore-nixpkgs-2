From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kube3d: increase discoverability
Date: Wed, 18 Nov 2020 17:32:49 +0000
Message-ID: <99563.c729834490@nixpkgs.nixlore.dev>
In-Reply-To: <99563@nixpkgs.nixlore.dev>
References: <99563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99563#issuecomment-729834490
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO it makes more sense for me that something called an "Array" actually be an array. 

Totally agree with that, it's only that in the examples I remember, it was always a string. And if it ain't broke, don't fix it.
But not idea if there is a recommended way for that, I didn't find anything in the docs.

> If stdenv is only being used for stdenv.lib then why not just grab lib directly like many other golang packages.

It makes sense to me, I only wanted to know if there are some best practices about it.

To me, it's ok to merge your changes, I just wanted to know if there are some guide lines about that topics
