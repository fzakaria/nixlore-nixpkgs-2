From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 19:40:14 +0000
Message-ID: <89731.c695348626@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695348626
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I remember I experienced this when I wanted to make `pdfsam-basic` switch from version 11 to 14, but that's irrelevant for this PR.

Hmm, I just tried switching `pdfsam-basic` from 11 to 14 and it seemed to work just fine.  At least I could split a PDF file. :shrug: 

> So the remaining work to be done is to test the packages in this list: ?

If you want to, then feel free to.  But I think that only making sure that the packages build is the typical standard for upgrades, so we should be fine here.  (Some people even argue that we should update core packages without necessarily fixing all dependencies: https://discourse.nixos.org/t/new-merge-policy-for-an-always-green-hydra/8889/17)
