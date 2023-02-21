From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Tue, 21 Feb 2023 10:14:15 +0000
Message-ID: <216577.c1438211070@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1438211070
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  However, gfortran also seems to include gcc and g++ in PATH.

This is probably a bug in the gfortran compiler wrappers? Pulling in gfortran should not override the c compiler from stdenv.
