From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Wed, 29 Mar 2023 22:50:02 +0000
Message-ID: <223745.r1364069956@nixpkgs.nixlore.dev>
In-Reply-To: <223745@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#pullrequestreview-1364069956
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am building on x86_64-darwin but should be good.

```
5 packages marked as broken and skipped:
liquidsoap python310Packages.guestfs python310Packages.guestfs.dist python311Packages.guestfs python311Packages.guestfs.dist

3 packages failed to build:
advi flitter ligo
```

advienne seems also broken on master but it is in the binary cache. flitter a dependencies fail to build. And ligo also. I have reviewed only basic change of `duneVersion = "3";` I will review the other points
