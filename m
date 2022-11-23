From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifi-poller: 2.1.3 -> 2.1.9
Date: Wed, 23 Nov 2022 13:27:34 +0000
Message-ID: <202030.c1325069704@nixpkgs.nixlore.dev>
In-Reply-To: <202030@nixpkgs.nixlore.dev>
References: <202030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202030#issuecomment-1325069704
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff This upgrade regressed and reintroduced the defect #201388.

I'm not quite sure how to prevent this regressing again -- is this missing a test?  I'd be happy to contribute one if someone could point me in the right direction.
