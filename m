From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: bail upon seeing git dependencies with install scripts
Date: Wed, 07 Dec 2022 19:25:25 +0000
Message-ID: <204877.c1341480498@nixpkgs.nixlore.dev>
In-Reply-To: <204877@nixpkgs.nixlore.dev>
References: <204877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204877#issuecomment-1341480498
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, as far as I know, there are some dependencies (like `node-sqlite3` here) where their install script runs fine. So, we have two options here:
> 
> 1. **Warn** instead of bailing
> 2. **Bail**, but allow the user to say "I want to try to see if this dependency works," via an environment variable or something
> 
> Would appreciate any thoughts on this.

I'm slightly inclined towards warning if it's non-fatal enough of the time and the warning would be somewhat prominent/not buried in the middle of logs

What is an example of a dependency that it breaks for?

(Also I'll do some actual testing on this PR in a bit, hopefully today or tomorrow)
