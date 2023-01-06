From: "bamhm182" <bamhm182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2021.12 -> 2022.12.4
Date: Fri, 06 Jan 2023 04:45:45 +0000
Message-ID: <206383.c1373139508@nixpkgs.nixlore.dev>
In-Reply-To: <206383@nixpkgs.nixlore.dev>
References: <206383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206383#issuecomment-1373139508
X-GitHub-Login: bamhm182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build

##### Possible improvements

* Already out of date. Could be updated to `2022.12.5` with the following sha: `sha256-rJ3Runuelg+wJfut6e5L0uVGeYoAkNK+VGRn1BsLnXM=`
* Burp Suite Community is great, but we should also consider adding the Pro version. I have done this here: https://github.com/bamhm182/nixpkgs/blob/wip-burpsuite/pkgs/tools/networking/burpsuite/default.nix

##### Comments

I found a template and edited this post. You can find my original post below.

I just went through the process of updating Burp Suite myself before seeing this PR. I made the same changes as you did, so the changes seem to check out.

FWIW, there's a new version 2022.12.5 out now. I also added a bit of code in to make it possible to install BurpSuite Pro instead of BurpSuite Community.

I am new to NixOS, so I don't know if it would be preferred to just update this PR with the changes I recommend to facilitate the Pro version, or if I should submit my own PR. If we should just add the changes here, you can find the Pro code and the new sha256's here:

https://github.com/bamhm182/nixpkgs/blob/wip-burpsuite/pkgs/tools/networking/burpsuite/default.nix
