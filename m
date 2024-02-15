From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fix plugin location using RPATH
Date: Thu, 15 Feb 2024 17:24:52 +0000
Message-ID: <200830.c1946672810@nixpkgs.nixlore.dev>
In-Reply-To: <200830@nixpkgs.nixlore.dev>
References: <200830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200830#issuecomment-1946672810
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reply to @ShamrockLee  https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1946259591

> > I'll test locally/on LXPLUS these 2 days.
> 
> I tried PyXRootD today. It largely works with LD_LIBRARY_PATH set to `${xrootd.out}/lib`. However, I haven't got a way to write a Python-based `xrdcp` alternative for `passthru.tests`.

About LD_LIBRARY_PATH, I did not need it this time. What is a trigger for it? Is there a reproducer with a public URL?
