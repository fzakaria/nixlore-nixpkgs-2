From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura-graphql-engine: reduce closure size
Date: Sat, 26 Sep 2020 03:32:20 +0000
Message-ID: <98807.c699308771@nixpkgs.nixlore.dev>
In-Reply-To: <98807@nixpkgs.nixlore.dev>
References: <98807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98807#issuecomment-699308771
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great!
> 
> Just out of curiosity, can you tell me how you measured this?

it's listed as one of the check when making a PR:
```
 Determined the impact on package closure size (by running nix path-info -S before and after)
```
