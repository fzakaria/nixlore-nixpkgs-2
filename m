From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages
Date: Tue, 11 May 2021 00:01:25 +0000
Message-ID: <122286.c837522573@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286#issuecomment-837522573
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice I tried fixing tamarin-prover, which hadn‘t built since January.

The problem is that tamarin-prover 1.6.0 is not compatible with maude 3.1.0 which we have in nixpkgs now. I can get it to build by disabling the checks, but it looks like the program won‘t work correctly then. So I opted to err on the save side and marked the package broken. Please feel free to choose a different solution at any time.
