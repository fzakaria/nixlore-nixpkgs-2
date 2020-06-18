From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: global search for most recent version (across the different branches python-updates/haskell-updates/staging etc)
Date: Thu, 18 Jun 2020 13:12:58 +0000
Message-ID: <90915.c646008191@nixpkgs.nixlore.dev>
In-Reply-To: <90915@nixpkgs.nixlore.dev>
References: <90915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90915#issuecomment-646008191
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be valuable if we had a cron job that would hourly or so evaluate all branches/channels to obtain available attributes, and present that data so it can be queried. Note for channels we already have the `packages.json` in https://channels.nixos.org/.

Also, you can use `git log --branch=* --grep mypackage` to find changes related to your package of interest.
