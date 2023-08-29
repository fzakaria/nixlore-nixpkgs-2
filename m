From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Tue, 29 Aug 2023 00:50:53 +0000
Message-ID: <251045.c1696614268@nixpkgs.nixlore.dev>
In-Reply-To: <251045@nixpkgs.nixlore.dev>
References: <251045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251045#issuecomment-1696614268
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

debugpy was blocking my nixos rebuilds through cf2004afe4d4b95a295c63c911e949e40915eedb. Updating to a999c1cc0c9eb2095729d5aa03e0d8f7ed256780 resolved it for me.
That's about all the testing I did at the time, and figured it was good. Sorry about that.
