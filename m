From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Fri, 19 Feb 2021 00:08:54 +0000
Message-ID: <113244.c781718141@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-781718141
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: 
- exposing images as a config option, needs a bit of review and more testing
- cleaned up the state directory structures
- tested Oauth integration between services
- added better dependencies between buildsrht and buildsrht-worker for restarts

Tested against `staging` as well. 

Edit: apologies to pulling in more reviewers (accidentally pushed a merge with staging)
