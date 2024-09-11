From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 11 Sep 2024 15:23:01 +0000
Message-ID: <251706.c2343982867@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2343982867
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and updated the packages. I also made a new repository to solve the jawiki issue: https://github.com/musjj/jawiki-archive.

@stephen-huan 

Sorry for the late reply.

> As suggested in [#296035 (comment)](https://github.com/NixOS/nixpkgs/pull/296035#issuecomment-1998924322) I think it is cleaner to split the dictionary into a separate derivation (e.g. [mozcdic-ut](https://github.com/stephen-huan/nixos-config/blob/master/pkgs/tools/inputmethods/mozcdic-ut/default.nix)).

How would this work? Should it be split into 3 different packages like:

- `mozcdic-ut`
- `mozc`
- `mozc-ut`

What do you think?

I might wait out and see if @pineapplehunter's https://github.com/NixOS/nixpkgs/pull/314248 gets merged since it seems like it fulfills the concerns around modularity better.
