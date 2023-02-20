From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Mon, 20 Feb 2023 16:00:33 +0000
Message-ID: <216577.c1437239867@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1437239867
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be connected to the Fortran compiler. This works:
```
openmm = callPackage ../development/libraries/science/chemistry/openmm {
  gfortran = gfortran11;
 };
```
