From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: bail upon seeing git dependencies with install scripts
Date: Tue, 06 Dec 2022 23:11:29 +0000
Message-ID: <204877.c1340139090@nixpkgs.nixlore.dev>
In-Reply-To: <204877@nixpkgs.nixlore.dev>
References: <204877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204877#issuecomment-1340139090
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I should have ran the tests on the last commit before pushing... oops.

So, as far as I know, there are some dependencies (like `node-sqlite3` here) where their install script runs fine. So, we have two options here:

1. **Warn** instead of bailing
2. **Bail**, but allow the user to say "I want to try to see if this dependency works," via an environment variable or something

Would appreciate any thoughts on this.
