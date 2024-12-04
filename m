From: "henriqueqc" <henriqueqc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cntlm: does not work properly compared to Ubuntu
Date: Wed, 04 Dec 2024 00:27:17 +0000
Message-ID: <146097.c2515865575@nixpkgs.nixlore.dev>
In-Reply-To: <146097@nixpkgs.nixlore.dev>
References: <146097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146097#issuecomment-2515865575
X-GitHub-Login: henriqueqc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem @carlosdagos . For some reason, if the hostname is `nixos` it does not work. Changing it to something different worked.

I recompiled the same version from source in both Ubuntu and NixOs and used the `-M` together with the `-v` argument to test the configuration. I noticed that the only difference was the hostname. Changing the hostname to something other than `nixos` worked. Seems like a very strange behavior, but I did not investigated further to know exactly why this is.

I know that you report was years ago, so I'm just commenting here in case anyone else hits the same problem.
