From: "astatide" <astatide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Thu, 01 Jul 2021 07:18:47 +0000
Message-ID: <116393.c871991831@nixpkgs.nixlore.dev>
In-Reply-To: <116393@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#issuecomment-871991831
X-GitHub-Login: astatide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OH, it looks like the version that the .nix downloads is actually older than the PR you made, so it doesn't have any of those fixes in place.  Updating the file to version 2.0.10 (and updating the sha as appropriate) makes the package work.  Here's a [gist with the updated file](https://gist.github.com/astatide/73649ae9c9e857486cbc454869aaeb3f).
