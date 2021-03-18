From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: cannot download certdata2pem.py from any mirror
Date: Thu, 18 Mar 2021 21:33:14 +0000
Message-ID: <116764.c802316517@nixpkgs.nixlore.dev>
In-Reply-To: <116764@nixpkgs.nixlore.dev>
References: <116764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116764#issuecomment-802316517
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nasyxx Thanks for reporting. In case debian mirror is still not available, running `nix-prefetch-url 'https://git.launchpad.net/ubuntu/+source/ca-certificates/plain/mozilla/certdata2pem.py?id=47e49e1e0a8a1ca74deda27f88fe181191562957' --name certdata2pem.py` should fix the issue for you.
