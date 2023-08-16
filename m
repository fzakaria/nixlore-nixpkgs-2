From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: use buildNpmPackage
Date: Wed, 16 Aug 2023 22:55:18 +0000
Message-ID: <243664.c1681370597@nixpkgs.nixlore.dev>
In-Reply-To: <243664@nixpkgs.nixlore.dev>
References: <243664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243664#issuecomment-1681370597
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could the cache be constructed from multiple package-lock.json files?

I've considered adding support for this for multiple reasons now. I'll gauge what changes might be required a bit later, and then open an issue and add it to our project board if we think it would bring enough value

> Do you have any recommendations for how to install packages that include running npm install on nested directories?

We do not currently have recommendations for that in situations where upstream has weird locking like this, no. Is it just required to run tests here?
