From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Fri, 04 Sep 2020 18:41:25 +0000
Message-ID: <96624.c687317199@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#issuecomment-687317199
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think having these packages in Nixpkgs is a good idea. We've had them in the past, and they were problematic because of incompatible dependencies. As commented by @jonringer, the same applies to this PR.

Check e.g. `git log oslo` and `git log keystoneclient`.
