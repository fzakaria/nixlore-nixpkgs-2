From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scalapack: 2.1.0 -> 2.2.0
Date: Mon, 07 Feb 2022 12:28:52 +0000
Message-ID: <158051.c1031415043@nixpkgs.nixlore.dev>
In-Reply-To: <158051@nixpkgs.nixlore.dev>
References: <158051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158051#issuecomment-1031415043
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The MPI interface usually has a fixed definition with 4 byte integers (there might be an Intel version with 8 byte).

Thank you for the explanation. My confusion was caused by an older attempt to make Scalapack work with 8 byte integers https://github.com/albandil/scalapack-ilp64, that required 8 byte MPI. OpenMPI can be built with 8 byte integers to support it. I've used this long time ago for [GlobalArrays and Molcas](https://gitlab.com/Molcas/OpenMolcas/-/issues/159). Nice to know, that there is now a solution without the need for an extra MPI.
