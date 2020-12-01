From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP default extensions not documented
Date: Tue, 01 Dec 2020 07:39:44 +0000
Message-ID: <105161.c736284826@nixpkgs.nixlore.dev>
In-Reply-To: <105161@nixpkgs.nixlore.dev>
References: <105161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105161#issuecomment-736284826
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this suggestion.

I also think that we should reduce the default set of extensions at some point. This may be the same point as we document it :wink: 

I know that this will break things, but to be honest: shipping all databases by default was only done to don't force people to recompile PHP. On all other distros one have to install the extensions for the database you want to use. Defaulting to a smaller set isn't wrong. But I'm not sure how to make this break to make sure that people get to know it at build time rather than run time when things breaks :smile:
