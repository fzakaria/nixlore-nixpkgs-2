From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gtkme: init at version 1.5.1
Date: Fri, 25 Feb 2022 05:59:26 +0000
Message-ID: <161423.c1050551111@nixpkgs.nixlore.dev>
In-Reply-To: <161423@nixpkgs.nixlore.dev>
References: <161423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161423#issuecomment-1050551111
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl I fixed that it was missing `gtk3` as a `nativeBuildInput`. Probably couldn't find some gtk-devel headers.

I can confirm, that works. You did not implement the change in the last force push. Also I wonder if it would have to go to `checkInputs` or `propagatedBuildInputs` instead?
