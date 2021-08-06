From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: 2.4pre20210707_02dd6bb -> 2.4pre20210802_47e96bb
Date: Fri, 06 Aug 2021 10:52:10 +0000
Message-ID: <132739.c894177471@nixpkgs.nixlore.dev>
In-Reply-To: <132739@nixpkgs.nixlore.dev>
References: <132739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132739#issuecomment-894177471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've checked, hydra-unstable has not been updated since may so I'm not sure if this release breaks it specifically.

I'm pretty sure it does because some internal C++ APIs that Hydra uses were changed (at least that was the case for all the other build problems in the past).

Triggering an ofborg build for hydra-unstable to get you some logs:

@ofborg build hydra-unstable
