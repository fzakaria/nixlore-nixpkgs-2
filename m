From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.mpi4py` fails tests with segfault on unstable
Date: Wed, 01 Feb 2023 10:41:39 +0000
Message-ID: <212220.c1411844986@nixpkgs.nixlore.dev>
In-Reply-To: <212220@nixpkgs.nixlore.dev>
References: <212220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212220#issuecomment-1411844986
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe let's start with adding OMPI_MCA_btl="vader,self" to the test phase to get the ball rolling and improve further at a later time if necessary.

Isn't that just masking the problem? It then may just break at run time, which is could be super annoying for someone who does not know why this happens.
