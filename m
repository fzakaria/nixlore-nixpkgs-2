From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Wed, 03 Mar 2021 19:50:58 +0000
Message-ID: <113244.c790010441@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-790010441
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek do you know how to setup the oauth for the git service so that it can answer this type of query? 
https://man.sr.ht/git.sr.ht/#setting-a-custom-readme
I only get the response `Authentication error: Invalid or expired OAuth token` from the graphql api.

Why did you remove the gitsrht-api package? In any case, I was able to re-include it and include a basic service for it, but I'm still confused as to this error because I get no logging outputs.
