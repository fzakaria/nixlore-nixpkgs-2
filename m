From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.elgato: init at 2.1.1
Date: Fri, 18 Jun 2021 00:35:12 +0000
Message-ID: <126047.c863647123@nixpkgs.nixlore.dev>
In-Reply-To: <126047@nixpkgs.nixlore.dev>
References: <126047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126047#issuecomment-863647123
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @frenck I don't want to sound rude, but sorry, then you need to change your license. Is this truly an open source or a proprietary software indeed? There is nothing bad in adding this package to nix collection. On the contrary, it only gives it popularization, and most importantly, helps other people. People who use this package in Nix/NixOS would not disturb you in any manner related to the packaging in our system.

[This is all my personal opinion and not the position of "The NixOS Project" or anything like that]

We've had discussions about this - in a few other issues, for other HA dependencies authored by frenck; authors of software are free to express their wishes above and beyond what the license they've chosen actually requires, and as part of the OSS ecosystem it's our responsibility to listen to and consider those requests. We should remain respectful of these requests and the human beings behind them, even if we ultimately choose not to abide by them.

For better or for worse, in NixOS "we've" decided to continue to try to package this software: in NixOS, we provide a different user experience for HA than upstream provides as a result of our declarative-configuration philosophy, and as a result as responsible members of the OSS ecosystem we need to do our part in trying to reduce the support load on upstream - we expect that users of NixOS who use the HA packaging we provide will be aware of these implications (because, well, they're users of NixOS: they're probably used to things being a little different), and that there are clear escape hatches if they choose to run HA in an upstream-supportable way (using `virtualisation.oci-containers` to run the provided Docker container, for instance, or manually packing a venv in a way that `pip` will work).

The HA ecosystem is large, and the team can't possibly understand and make everything work every weird configuration that users throw at them, so I harbour no ill will towards them for wanting to reduce the scope of configurations that they're willing to support, and am extremely grateful for all the work they, and other OSS maintainers, put into providing this software for everyone to use for free.

[This is all my personal opinion and not the position of "The NixOS Project" or anything like that]
