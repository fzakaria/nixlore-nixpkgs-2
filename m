From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Sat, 08 Oct 2022 12:45:28 +0000
Message-ID: <187978.c1272311226@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1272311226
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update for the dependencies above: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1227122103
- suricatta got merged in another PR a couple of weeks ago, but only in their master branch so that'll require a backport to their 6.x branch if we want an update; I don't think there's any hurry though so won't bother asking
- systemd merged my PR and it's in v252-rc1; they plan on backporting it to stable after it's had some testing on master (probably after release?) so we'll get it sooner or later as well now

I don't think there's any hurry for these; but I'd like to get pahole in ( https://github.com/NixOS/nixpkgs/pull/194551 ) as it's had some nice performance improvement through parallelism of the BTF encoder if one of you could take a look :)
