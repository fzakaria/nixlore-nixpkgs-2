From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of macOS
Date: Sun, 04 Apr 2021 00:48:54 +0000
Message-ID: <116341.c812949286@nixpkgs.nixlore.dev>
In-Reply-To: <116341@nixpkgs.nixlore.dev>
References: <116341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116341#issuecomment-812949286
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another minor thing that is broken because of this is zig [see PR](https://github.com/NixOS/nixpkgs/pull/94559)
(it's probably not a priority but just adding it here for consideration)

Regarding Apple SDK
Personally I would vote for the functional approach that you mentioned.
Packaging every version of the sdk and letting every package define the minimum version they require.
The only problem I see with that approach would be potentially for Big Sur users, if they need to override every package they install to define the sdk they need, it could quickly get tedious.
I think the main thing that will decide this is, do we know what the impact on the hydra builds this would have? Would this be possible or is it something that would not get feasible past a certain number of package?
