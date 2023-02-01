From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.mpi4py` fails tests with segfault on unstable
Date: Wed, 01 Feb 2023 10:14:54 +0000
Message-ID: <212220.c1411808939@nixpkgs.nixlore.dev>
In-Reply-To: <212220@nixpkgs.nixlore.dev>
References: <212220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212220#issuecomment-1411808939
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe let's start with adding `OMPI_MCA_btl="vader,self"` to the test phase to get the ball rolling and improve further at a later time if necessary.
