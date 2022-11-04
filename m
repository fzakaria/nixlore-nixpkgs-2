From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Fri, 04 Nov 2022 01:02:06 +0000
Message-ID: <199243.c1302837081@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1302837081
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Why would you predicate fixing nixpkgs derivations on ARM on the ability and desire of upstream owners to accept patches for all broken packages in a timely manner?

They don't need to accept them, they just need to be submitted upstream and then the patches can be `fetchpatch`ed  here.

IIRC this is the third or fourth "patch go.{mod,sum}" PR submitted in the last couple of years and it's always been the same answer. 

Not wasting any more time debating this.

@wegank Thank you, I appreciate the effort but this isn't going to be merged. Closing.
