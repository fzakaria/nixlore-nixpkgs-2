From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: use lib.recursiveUpdate instead of // operator
Date: Tue, 22 Mar 2022 12:09:47 +0000
Message-ID: <165259.c1075096934@nixpkgs.nixlore.dev>
In-Reply-To: <165259@nixpkgs.nixlore.dev>
References: <165259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165259#issuecomment-1075096934
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed a small mistake in the description. I wrote `extraFlags` instead of `extraConfig`. I fixed my mistake.
@roberth while the option is called `extraConfig` and not `settings`, it is not a string. It looks to me like it's already following the spirit of RFC42, just with a different name. Please correct me if I'm wrong.
