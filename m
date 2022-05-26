From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: stop testing integrations
Date: Thu, 26 May 2022 12:21:19 +0000
Message-ID: <174718.c1138519279@nixpkgs.nixlore.dev>
In-Reply-To: <174718@nixpkgs.nixlore.dev>
References: <174718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174718#issuecomment-1138519279
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: 

> Also implement optional-depdencies passthru attr set and clean up unused dependencies.

I think this is more boilerplate than it's worth.  Most of the entries are literally `rq = [ rq ]`.  They are also not used anywhere and not tested either.
