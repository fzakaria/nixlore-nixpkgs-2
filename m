From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phosh: add Phosh, the Phone Shell
Date: Sat, 07 May 2022 12:24:10 +0000
Message-ID: <153940.r965327133@nixpkgs.nixlore.dev>
In-Reply-To: <153940@nixpkgs.nixlore.dev>
References: <153940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153940#pullrequestreview-965327133
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I find it rather unintuitive that this is under `services.xserver`, yet it doesn't use x11 nor does require `services.xserver.enable = true;`, but I think the same problem applies to all desktop managers.

Working on my pinephone using https://github.com/NixOS/mobile-nixos/pull/352 :)

![img_20220507_141710](https://user-images.githubusercontent.com/3621083/167254351-397bc081-8e0c-4db6-b52d-c9e6d25001b1.jpg)

Reviewed-by: roosemberth <roosemberth@users.noreply.github.com>
