From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 26 Sep 2021 13:50:42 +0000
Message-ID: <107056.c927309899@nixpkgs.nixlore.dev>
In-Reply-To: <107056@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#issuecomment-927309899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PlPlot with WX driver (backend) doesn't build on Darwin

@ShamrockLee you don't have to work that hard with `@ofborg` to make everything here build on Darwin. It'd be great if the package will be added for everyone else. The community will appreciate though the efforts done so far (choosing `mpich` for that purpose etc.).

Here's a small rewrite of the PR here with the parts of the review not addressed, it was easier to do it then explain in words:

https://github.com/NixOS/nixpkgs/compare/master...doronbehar:pkg/gnudatalanguage?expand=1
