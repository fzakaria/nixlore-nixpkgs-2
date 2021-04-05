From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] KDE Frameworks 5.80 and Applications 20.12.3
Date: Mon, 05 Apr 2021 10:10:21 +0000
Message-ID: <117947.c813320357@nixpkgs.nixlore.dev>
In-Reply-To: <117947@nixpkgs.nixlore.dev>
References: <117947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117947#issuecomment-813320357
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how about tagging the minimum required Qt version on a frameworks/plasma release level instead of having to tag the individual packages?

I implemented this, and it doesn't seem to have broken anything as all applications were already using the latest Qt version.

I was (finally) able to work around the breakage in `staging`, so I am testing this now.
