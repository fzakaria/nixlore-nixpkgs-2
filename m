From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 0.9.10 -> 1.0
Date: Fri, 25 Feb 2022 13:54:11 +0000
Message-ID: <159459.c1050872981@nixpkgs.nixlore.dev>
In-Reply-To: <159459@nixpkgs.nixlore.dev>
References: <159459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159459#issuecomment-1050872981
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m seeing the following on x86_64-darwin. Not sure about aarch64-darwin because it’s building lots of stuff while x86_64-darwin is waiting around to get going. Possibly related to #156420?

```
error: undefined variable 'transfig'

       at /Users/reckenrode/.cache/nixpkgs-review/pr-159459-5/build.nix:28228:9:

        28227|         transcrypt
        28228|         transfig
             |         ^
        28229|         transifex-client
```
