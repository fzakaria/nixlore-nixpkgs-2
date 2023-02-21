From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Tue, 21 Feb 2023 13:26:19 +0000
Message-ID: <216577.c1438489328@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1438489328
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure with GCC 12 is certainly an `openmm` upstream bug which, I assume, will be fixed sooner or later. 
However, the bug that gfortran overrides c compilers is most likely a problem on our end (probably in the compiler wrapper).
