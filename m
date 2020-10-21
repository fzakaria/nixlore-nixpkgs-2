From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix kdeconnect
Date: Wed, 21 Oct 2020 19:06:31 +0000
Message-ID: <101272.c713812499@nixpkgs.nixlore.dev>
In-Reply-To: <101272@nixpkgs.nixlore.dev>
References: <101272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101272#issuecomment-713812499
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense to me, but I'd be surprised if it'd help, considering https://github.com/NixOS/nixpkgs/issues/100707. Maybe use `libsForQt514.callPackage` until https://github.com/NixOS/nixpkgs/issues/100707 is fixed?
