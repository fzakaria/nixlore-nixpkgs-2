From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Puddletag fails to run
Date: Fri, 27 Jan 2023 08:17:15 +0000
Message-ID: <212738.c1406162756@nixpkgs.nixlore.dev>
In-Reply-To: <212738@nixpkgs.nixlore.dev>
References: <212738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212738#issuecomment-1406162756
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is interesting. The command definitely fails for me. (I was incorrectly saying `nixpkgs-unstable`, but I am also using `nixos-unstable`).

I have trouble debugging this. I had a look at the wrapper shell script, and all looks fine. The paths are ok and do exist.
