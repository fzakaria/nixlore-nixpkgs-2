From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help packaging cisco packet-tracer computer networking tool:
Date: Tue, 30 Mar 2021 15:45:31 +0000
Message-ID: <97635.c810371998@nixpkgs.nixlore.dev>
In-Reply-To: <97635@nixpkgs.nixlore.dev>
References: <97635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97635#issuecomment-810371998
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've edited @buckley310 derivation a bit to suit my needs.
> I run packettracer with bubblewrap, so it can't access the net and I can skip the login
>
> https://gist.github.com/ranfdev/88c4b49a26b1c9ed5fb540f0cbf75532
>
> To run (you probably need to add the nixpkgs-unstable channel before):
>
> ```shell
> nix-shell -p "with import <nixpkgs-unstable> {}; callPackage ./packet-tracer.nix {}" --run packettracer
> ```
do you have workaround for version 8? there's strange issue with the permission.
