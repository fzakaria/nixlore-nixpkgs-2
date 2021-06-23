From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] cherrytree: 0.39.4 -> 0.99.37
Date: Wed, 23 Jun 2021 07:48:04 +0000
Message-ID: <127714.c866611920@nixpkgs.nixlore.dev>
In-Reply-To: <127714@nixpkgs.nixlore.dev>
References: <127714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127714#issuecomment-866611920
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 

>  the big difference in version seems to be due to the port to a different language and not incompatibilities.

IMO, something as invasive as Python → C++ port will potentially introduce tons of incompatibilities so it does not really feel safe to backport.
