From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 6.2.0 -> 6.3.0
Date: Thu, 26 Jan 2023 10:47:35 +0000
Message-ID: <212736.c1404831944@nixpkgs.nixlore.dev>
In-Reply-To: <212736@nixpkgs.nixlore.dev>
References: <212736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212736#issuecomment-1404831944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got push back from @SuperSandro2000 in #199592 when I tried to do this with two copies of `default.nix`, I am not opposed, but I agree that, considering the complexity of packaging this application, one file is the better way to manage the derivations. we could probably do something with `overrideAttrs`, but the current packaging strategy was suggested by @SuperSandro2000, so I used it. if you can be concrete in your alternative, I am happy to mock it up or review it.

We don't want to duplicate the entire file and using overwrites here is unnecessary.
If splitting the default.nix into a release and beta file helps updating, then we can do that.
