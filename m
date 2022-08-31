From: "macalinao" <macalinao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: init at 0.8.11
Date: Wed, 31 Aug 2022 22:40:30 +0000
Message-ID: <188987.c1233497839@nixpkgs.nixlore.dev>
In-Reply-To: <188987@nixpkgs.nixlore.dev>
References: <188987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188987#issuecomment-1233497839
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > any idea what it would take to get this merged? No rush-- just curious if I've missed anything. Thanks!
> 
> I leaved a comment at [#188655 (comment)](https://github.com/NixOS/nixpkgs/pull/188655#issuecomment-1232431527) I just want to make sure we really need this old version of solc for move's test.
> 
> 1. Normally the compiler are backward compatible
> 2. Is it mentioned in the upstream that the specific version of solc is needed?
> 
> Adding a new version of solc is fine. But if the purpose is just to workaround some upstream bug in their test suite, the maintenance cost probably don't worth it (in this case we can simply disable move's solc test suite)

The compiler is usually not backward compatible-- people pin different versions all the time
