From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot get wiki-js git storage working.
Date: Sat, 24 Dec 2022 07:03:06 +0000
Message-ID: <206964.c1364475544@nixpkgs.nixlore.dev>
In-Reply-To: <206964@nixpkgs.nixlore.dev>
References: <206964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206964#issuecomment-1364475544
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started looking into this on my own. I updated the repro steps and added the error messages I'm getting.

Wiki-js can write out the files, but none of the git opterations (repo creation, adding the files, committing) seem to work. Looking through the logs, I get `Error: spawn git ENOENT`. It seems like wiki-js cannot find or use git somehow, though I confirmed that git is installed and the wiki-js user can run it.
