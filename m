From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Wed, 20 Sep 2023 08:40:08 +0000
Message-ID: <255657.c1727245990@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1727245990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mostly as i can't seem to figure out how to implement it myself, if you know who could, please ping them

We can't just run the following in postFetch:
- mv the files to a temporary directory
- zip them with the deterministic flags copied from somewhere in nixpkgs
- move the archive to $out
