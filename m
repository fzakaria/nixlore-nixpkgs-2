From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] ammonite_2_xx: 2.3.8 -> git, ammonite_3_00: init at 3.0.0-M3
Date: Mon, 22 Feb 2021 21:54:53 +0000
Message-ID: <113967.c783700618@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967#issuecomment-783700618
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would really not want to lose track of the tagged versions here.
> It is fine to actually build from source but we should not just use the git HEAD if actual tags are available.
> Anybody is free to create an overlay to use any git commit but an unstable version should not be in nixpkgs.

1. What is wrong with tagged versions: tags are set rarely and they do not follow Scala development. The latest tagged Ammonite is for Scala 2.12.10, the latest Scala is 2.12.13. (2.13.x lags too). And there is no tagged version for Dotty at all.
2. I am not looking for any sort of inclusion into nixpkgs (why should I care?), I am looking for code review and feedback from expediences devs.
