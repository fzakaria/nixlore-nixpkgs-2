From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Thu, 09 Dec 2021 19:35:29 +0000
Message-ID: <148479.c990169565@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-990169565
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand why people will want to keep Rack 1 around. There are certainly some very popular modules that either won't make it over to v2 or just haven't yet. That said, I also get the impression that v1 is being quickly abandoned by VCV. And, if I understand correctly, the VCV "Library" (essentially an app store that is the official place to obtain plugins and modules) is now hiding any plugins or modules that haven't been released for v2. So if a user doesn't already have the v1 plugins they want to use installed, they may have to go to the Github repos and web sites for those plugins and download them manually. For this reason, I think v2 should probably be the default `vcv-rack` package in nixpkgs 22.05, but maybe it should be a separate `vcv-rack-2` package in 21.11, with v1 remaining the default so that users' VCV Rack patches don't suddenly become unusable for them because they are running a version that doesn't have the modules they need.
